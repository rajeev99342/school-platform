#!/usr/bin/env python3
"""Lint the local Keycloak realm export against the ADR-014 security baseline.

Usage: scripts/check-keycloak-realm.py [path/to/realm.json]
       scripts/check-keycloak-realm.py --self-test
Default path: infra/keycloak/realm-school-platform.json. Exits 1 on any violation.
--self-test checks that the committed realm passes and that known-bad variants fail.
Standard library only.

Policy notes:
- The export must contain exactly one client, school-platform-app. Any other client (public or
  confidential) is a violation: the built-in Keycloak clients are created by Keycloak itself and are
  not part of the export, and a second app client would need its own security review.
- Personal-data claims (email, names, username, phone, address) may go into the ID token and
  userinfo only, never into access tokens sent to the API.
- No role or group mappers reach the app client: authorization is application-owned (ADR-011/014).
- The app client has no `email` or `profile` default scope (data minimisation, ADR-021).
- The realm-level `defaultDefaultClientScopes` / `defaultOptionalClientScopes` (used for clients
  Keycloak creates itself) are explicit and never contain `offline_access`.
- `offline_access` is allowed only as an OPTIONAL scope of the app client, which phones request
  (ADR-023); offline sessions must have a maximum lifespan of at most 30 days.
- Sign-in is phone number + SMS OTP only (ADR-025): the realm browser flow is `phone-otp-browser`
  with the `phone-otp` authenticator and no password, username or email form; no client overrides
  the flow; no user has credentials; login with email, registration, reset password, remember-me
  and direct grants are off; the user profile declares an admin-only `phone_number` with the +91
  pattern; VERIFY_PROFILE and UPDATE_PROFILE are disabled; dev users have unique, valid numbers.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_REALM = ROOT / "infra" / "keycloak" / "realm-school-platform.json"

APP_CLIENT = "school-platform-app"
API_AUDIENCE = "school-platform-api"
BROWSER_FLOW = "phone-otp-browser"
PHONE_OTP_PROVIDER = "phone-otp"
DENY_FLOW_BINDINGS = ("registrationFlow", "directGrantFlow", "resetCredentialsFlow", "firstBrokerLoginFlow")
DENY_AUTHENTICATOR = "deny-access-authenticator"
UNIQUE_PHONE_VALIDATOR = "up-unique-phone-number"
# Built-in authenticators that ask for a password, username or email: never in the browser flow.
PASSWORD_FORMS = {"auth-username-password-form", "auth-username-form", "auth-password-form",
                  "auth-spnego", "auth-otp-form", "auth-conditional-otp-form", "identity-provider-redirector",
                  "auth-x509-client-username-form", "webauthn-authenticator-passwordless",
                  "auth-username-passkey-form", "idp-username-password-form"}
PHONE_ATTRIBUTE = "phone_number"
PHONE_PATTERN = r"^\+91[6-9]\d{9}$"
DISABLED_REQUIRED_ACTIONS = ("VERIFY_PROFILE", "UPDATE_PROFILE")
USER_PROFILE_COMPONENT = "org.keycloak.userprofile.UserProfileProvider"
EXPECTED_REDIRECTS = {"http://localhost:3000/auth/callback", "com.acme.schoolplatform:/oauth2redirect"}
EXPECTED_ORIGINS = {"http://localhost:3000"}
# Keys whose values are credentials and must never be committed.
PII_SCOPES = {"profile", "email", "phone", "address"}
PII_CLAIMS = {"email", "email_verified", "name", "given_name", "family_name", "middle_name",
              "nickname", "preferred_username", "phone_number", "phone_number_verified", "address",
              "birthdate"}
ROLE_MAPPERS = {"oidc-usermodel-realm-role-mapper", "oidc-usermodel-client-role-mapper",
                "oidc-group-membership-mapper", "oidc-role-name-mapper", "oidc-hardcoded-role-mapper"}
OFFLINE_SCOPE = "offline_access"
MAX_OFFLINE_LIFESPAN = 2592000  # 30 days (ADR-023)
FORBIDDEN_DEFAULT_SCOPES = {"email", "profile"}
SECRET_KEYS = {"secret", "clientsecret", "client_secret", "password", "hashedsaltedvalue",
               "secretdata", "credentialdata", "value"}

errors: list[str] = []


def fail(message: str) -> None:
    errors.append(message)


def is_true(value: object) -> bool:
    return value is True or (isinstance(value, str) and value.lower() == "true")


def walk(node: object, path: str = "$"):
    """Yield (path, key, value) for every key in the document."""
    if isinstance(node, dict):
        for key, value in node.items():
            child = f"{path}.{key}"
            yield child, key, value
            yield from walk(value, child)
    elif isinstance(node, list):
        for index, value in enumerate(node):
            yield from walk(value, f"{path}[{index}]")


def check_secrets(realm: dict) -> None:
    for path, key, value in walk(realm):
        if key.lower() not in SECRET_KEYS or isinstance(value, (dict, list)) or value in (None, ""):
            continue
        is_credential_value = key.lower() == "value" and ".credentials[" in path
        if key.lower() == "value" and not is_credential_value:
            continue  # ordinary "value" fields (for example config entries) are not credentials
        fail(f"{path}: credential/secret values must not be in the realm export")


def check_uris(client: dict) -> None:
    attrs = client.get("attributes", {})
    logout = [u for u in str(attrs.get("post.logout.redirect.uris", "")).split("##") if u]
    for label, uris in (("redirectUris", client.get("redirectUris", [])),
                        ("webOrigins", client.get("webOrigins", [])),
                        ("post.logout.redirect.uris", logout)):
        for uri in uris:
            if "*" in uri:
                fail(f"client {client.get('clientId')}: wildcard in {label}: {uri}")
            if uri in ("+", "-"):
                fail(f"client {client.get('clientId')}: implicit origin '{uri}' in {label}")
    for key in ("rootUrl", "baseUrl", "adminUrl"):
        if "*" in str(client.get(key, "")):
            fail(f"client {client.get('clientId')}: wildcard in {key}")


def check_app_client(realm: dict, client: dict) -> None:
    attrs = client.get("attributes", {})
    expect = {
        "publicClient": True,
        "standardFlowEnabled": True,
        "implicitFlowEnabled": False,
        "directAccessGrantsEnabled": False,
        "serviceAccountsEnabled": False,
        "fullScopeAllowed": False,
    }
    for key, wanted in expect.items():
        if client.get(key) is not wanted:
            fail(f"client {APP_CLIENT}: {key} must be {str(wanted).lower()}")
    if attrs.get("pkce.code.challenge.method") != "S256":
        fail(f"client {APP_CLIENT}: pkce.code.challenge.method must be S256")
    for flag in ("oauth2.device.authorization.grant.enabled", "oidc.ciba.grant.enabled",
                 "standard.token.exchange.enabled"):
        if is_true(attrs.get(flag)):
            fail(f"client {APP_CLIENT}: {flag} must be off")
    if set(client.get("redirectUris", [])) != EXPECTED_REDIRECTS:
        fail(f"client {APP_CLIENT}: redirectUris must be exactly {sorted(EXPECTED_REDIRECTS)}")
    if set(client.get("webOrigins", [])) != EXPECTED_ORIGINS:
        fail(f"client {APP_CLIENT}: webOrigins must be exactly {sorted(EXPECTED_ORIGINS)}")
    if "secret" in client:
        fail(f"client {APP_CLIENT}: a public client must not carry a secret")

    scopes = {s.get("name"): s for s in realm.get("clientScopes", [])}
    if API_AUDIENCE not in client.get("defaultClientScopes", []):
        fail(f"client {APP_CLIENT}: {API_AUDIENCE} must be a default client scope")
    mappers = list(client.get("protocolMappers", []))
    mappers += scopes.get(API_AUDIENCE, {}).get("protocolMappers", [])
    audience_ok = any(
        m.get("protocolMapper") == "oidc-audience-mapper"
        and m.get("config", {}).get("included.custom.audience") == API_AUDIENCE
        and is_true(m.get("config", {}).get("access.token.claim"))
        for m in mappers)
    if not audience_ok:
        fail(f"client {APP_CLIENT}: no oidc-audience-mapper adding {API_AUDIENCE} to access tokens")
    defaults = client.get("defaultClientScopes", [])
    assigned = defaults + client.get("optionalClientScopes", [])
    for name in sorted(FORBIDDEN_DEFAULT_SCOPES & set(defaults)):
        fail(f"client {APP_CLIENT}: '{name}' must not be a default client scope (ADR-021)")
    if OFFLINE_SCOPE in defaults:
        fail(f"client {APP_CLIENT}: {OFFLINE_SCOPE} may only be an optional client scope (ADR-023)")
    if "roles" in assigned:
        fail(f"client {APP_CLIENT}: the 'roles' client scope must not be assigned (no IdP roles in tokens)")
    reachable = [("client", m) for m in client.get("protocolMappers", [])]
    reachable += [(name, m) for name in assigned for m in scopes.get(name, {}).get("protocolMappers", [])]
    for owner, mapper in reachable:
        if mapper.get("protocolMapper") in ROLE_MAPPERS:
            fail(f"client {APP_CLIENT}: role/group mapper '{mapper.get('name')}' reachable via {owner}")


def check_access_token_pii(realm: dict) -> None:
    owners = [(f"client scope {s.get('name')}", s.get("name"), s.get("protocolMappers", []))
              for s in realm.get("clientScopes", [])]
    owners += [(f"client {c.get('clientId')}", None, c.get("protocolMappers", []))
               for c in realm.get("clients", [])]
    for label, scope_name, mappers in owners:
        for mapper in mappers:
            config = mapper.get("config", {})
            if not is_true(config.get("access.token.claim")):
                continue
            if scope_name in PII_SCOPES or config.get("claim.name") in PII_CLAIMS \
                    or mapper.get("protocolMapper") == "oidc-full-name-mapper":
                fail(f"{label}: mapper '{mapper.get('name')}' puts personal data into access tokens")


def flow_providers(realm: dict, alias: str, seen: frozenset = frozenset()) -> list[str]:
    """Every authenticator reachable from a flow, following subflows (cycles are reported)."""
    flows = {f.get("alias"): f for f in realm.get("authenticationFlows", [])}
    if alias in seen:
        fail(f"flow {alias}: subflow cycle")
        return []
    flow = flows.get(alias)
    if flow is None:
        fail(f"flow {alias}: not defined in the realm export")
        return []
    found: list[str] = []
    for execution in flow.get("authenticationExecutions", []):
        if execution.get("requirement") == "DISABLED":
            continue
        if execution.get("authenticatorFlow") or execution.get("flowAlias"):
            found += flow_providers(realm, execution.get("flowAlias"), seen | {alias})
        elif execution.get("authenticator"):
            found.append(execution["authenticator"])
    return found


def user_profile(realm: dict) -> dict | None:
    components = realm.get("components", {}).get(USER_PROFILE_COMPONENT, [])
    for component in components:
        raw = component.get("config", {}).get("kc.user.profile.config", [])
        if isinstance(raw, list) and raw:
            try:
                return json.loads(raw[0])
            except json.JSONDecodeError:
                fail("realm: the user profile config is not valid JSON")
                return None
    return None


def check_phone_sign_in(realm: dict) -> None:
    """ADR-025: phone number + SMS OTP is the only way to sign in."""
    if realm.get("browserFlow") != BROWSER_FLOW:
        fail(f"realm: browserFlow must be {BROWSER_FLOW} (ADR-025)")
    else:
        providers = flow_providers(realm, BROWSER_FLOW)
        if PHONE_OTP_PROVIDER not in providers:
            fail(f"flow {BROWSER_FLOW}: must contain the {PHONE_OTP_PROVIDER} authenticator")
        for provider in sorted(set(providers) & PASSWORD_FORMS):
            fail(f"flow {BROWSER_FLOW}: password/username form '{provider}' is not allowed (ADR-025)")
    # S8-04: every other sign-in route is bound to a flow that only denies.
    flows = {f.get("alias"): f for f in realm.get("authenticationFlows", [])}
    for binding in DENY_FLOW_BINDINGS:
        alias = realm.get(binding)
        executions = flows.get(alias, {}).get("authenticationExecutions", []) if alias else []
        active = [e for e in executions if e.get("requirement") != "DISABLED"]
        if not active or any(e.get("authenticator") != DENY_AUTHENTICATOR or e.get("requirement") != "REQUIRED"
                             for e in active):
            fail(f"realm: {binding} must be bound to a flow with only a REQUIRED {DENY_AUTHENTICATOR} (S8-04)")
    for flag in ("loginWithEmailAllowed", "resetPasswordAllowed", "rememberMe"):
        if realm.get(flag) is not False:
            fail(f"realm: {flag} must be false (ADR-025)")
    for client in realm.get("clients", []):
        if client.get("authenticationFlowBindingOverrides"):
            fail(f"client {client.get('clientId')}: authentication flow overrides are not allowed (ADR-025)")
        if "phone" in client.get("defaultClientScopes", []) + client.get("optionalClientScopes", []):
            fail(f"client {client.get('clientId')}: the 'phone' client scope must not be assigned (ADR-025)")

    actions = {a.get("alias"): a for a in realm.get("requiredActions", [])}
    for alias in DISABLED_REQUIRED_ACTIONS:
        if alias not in actions or actions[alias].get("enabled") is not False:
            fail(f"realm: required action {alias} must be listed and disabled (ADR-025)")

    profile = user_profile(realm)
    if profile is None:
        fail("realm: the declarative user profile must be in the realm export (ADR-025)")
    else:
        if profile.get("unmanagedAttributePolicy") not in (None, "DISABLED"):
            fail("user profile: unmanaged attributes must be off (ADR-025)")
        attributes = {a.get("name"): a for a in profile.get("attributes", [])}
        for name in ("email", "firstName", "lastName"):
            if attributes.get(name, {}).get("required"):
                fail(f"user profile: {name} must not be required (ADR-025)")
        phone = attributes.get(PHONE_ATTRIBUTE)
        if phone is None:
            fail(f"user profile: {PHONE_ATTRIBUTE} must be declared (ADR-025)")
        else:
            pattern = phone.get("validations", {}).get("pattern", {}).get("pattern")
            if pattern != PHONE_PATTERN:
                fail(f"user profile: {PHONE_ATTRIBUTE} must be validated with the pattern {PHONE_PATTERN}")
            if UNIQUE_PHONE_VALIDATOR not in phone.get("validations", {}):
                fail(f"user profile: {PHONE_ATTRIBUTE} must use the {UNIQUE_PHONE_VALIDATOR} validator (S8-05)")
            permissions = phone.get("permissions", {})
            if permissions.get("edit") != ["admin"] or set(permissions.get("view", [])) - {"admin"}:
                fail(f"user profile: {PHONE_ATTRIBUTE} must be viewable and editable by admins only")
            if phone.get("multivalued"):
                fail(f"user profile: {PHONE_ATTRIBUTE} must not be multivalued")

    numbers: dict[str, str] = {}
    for user in realm.get("users", []):
        name = user.get("username", "?")
        if user.get("credentials"):
            fail(f"user {name}: credentials are not allowed; sign-in is by phone OTP (ADR-025)")
        values = user.get("attributes", {}).get(PHONE_ATTRIBUTE, [])
        if len(values) != 1 or not re.fullmatch(PHONE_PATTERN, str(values[0])):
            fail(f"user {name}: exactly one valid {PHONE_ATTRIBUTE} (+91XXXXXXXXXX) is required")
            continue
        if values[0] in numbers:
            fail(f"user {name}: {PHONE_ATTRIBUTE} duplicates user {numbers[values[0]]}")
        numbers[values[0]] = name


def check_realm(realm: dict) -> None:
    if realm.get("registrationAllowed") is not False:
        fail("realm: registrationAllowed must be false")
    if realm.get("bruteForceProtected") is not True:
        fail("realm: bruteForceProtected must be true")
    if str(realm.get("sslRequired", "external")).lower() == "none":
        fail("realm: sslRequired must not be none")
    if not isinstance(realm.get("accessTokenLifespan"), int) or realm["accessTokenLifespan"] > 300:
        fail("realm: accessTokenLifespan must be set and at most 300 seconds")

    if realm.get("offlineSessionMaxLifespanEnabled") is not True:
        fail("realm: offlineSessionMaxLifespanEnabled must be true (ADR-023)")
    lifespan = realm.get("offlineSessionMaxLifespan")
    if not isinstance(lifespan, int) or lifespan <= 0 or lifespan > MAX_OFFLINE_LIFESPAN:
        fail(f"realm: offlineSessionMaxLifespan must be set and at most {MAX_OFFLINE_LIFESPAN}")
    idle = realm.get("offlineSessionIdleTimeout")
    if not isinstance(idle, int) or idle <= 0 or idle > MAX_OFFLINE_LIFESPAN:
        fail(f"realm: offlineSessionIdleTimeout must be set and at most {MAX_OFFLINE_LIFESPAN}")

    # Clients Keycloak creates itself (account, account-console, admin-cli,
    # broker, realm-management, security-admin-console) get the realm's
    # default client scopes: offline_access must never be one of them.
    for key in ("defaultDefaultClientScopes", "defaultOptionalClientScopes"):
        value = realm.get(key)
        if not isinstance(value, list):
            fail(f"realm: {key} must be set explicitly (without {OFFLINE_SCOPE})")
        elif OFFLINE_SCOPE in value:
            fail(f"realm: {key} must not contain {OFFLINE_SCOPE} (ADR-023)")

    clients = realm.get("clients", [])
    for client in clients:
        check_uris(client)
        if client.get("clientId") != APP_CLIENT and OFFLINE_SCOPE in (
                client.get("defaultClientScopes", []) + client.get("optionalClientScopes", [])):
            fail(f"client {client.get('clientId')}: {OFFLINE_SCOPE} is allowed only on {APP_CLIENT}")
        if client.get("clientId") != APP_CLIENT:
            fail(f"client {client.get('clientId')}: only {APP_CLIENT} may be defined in the realm export")
    app = [c for c in clients if c.get("clientId") == APP_CLIENT]
    if len(app) != 1:
        fail(f"realm: exactly one client {APP_CLIENT} expected, found {len(app)}")
    else:
        check_app_client(realm, app[0])

    for user in realm.get("users", []):
        name = user.get("username", "?")
        if not str(user.get("email", "")).endswith("@example.test"):
            fail(f"user {name}: email must end with @example.test")
        extra_roles = set(user.get("realmRoles", [])) - {f"default-roles-{realm.get('realm')}"}
        if extra_roles:
            fail(f"user {name}: realm roles beyond the default role are not allowed: {sorted(extra_roles)}")
        if user.get("clientRoles"):
            fail(f"user {name}: client roles are not allowed")

    check_access_token_pii(realm)
    check_secrets(realm)
    check_phone_sign_in(realm)


def violations(realm: dict) -> list[str]:
    """Runs every check on a copy of the global error list and returns the violations."""
    saved = list(errors)
    errors.clear()
    try:
        check_realm(realm)
        return list(errors)
    finally:
        errors.clear()
        errors.extend(saved)


def self_test() -> int:
    """The committed realm passes; each known-bad variant fails with the expected message."""
    import copy

    base = json.loads(DEFAULT_REALM.read_text(encoding="utf-8"))

    def app(realm: dict) -> dict:
        return next(c for c in realm["clients"] if c.get("clientId") == APP_CLIENT)

    def mutate(change):
        realm = copy.deepcopy(base)
        change(realm)
        return realm

    def flow(realm: dict, alias: str) -> dict:
        return next(f for f in realm["authenticationFlows"] if f.get("alias") == alias)

    def profile_change(change):
        def apply(realm: dict) -> None:
            component = realm["components"][USER_PROFILE_COMPONENT][0]
            config = json.loads(component["config"]["kc.user.profile.config"][0])
            change(config)
            component["config"]["kc.user.profile.config"] = [json.dumps(config)]
        return apply

    def phone_attr(config: dict) -> dict:
        return next(a for a in config["attributes"] if a["name"] == PHONE_ATTRIBUTE)

    def add_password_form(realm: dict) -> None:
        forms = next(e["flowAlias"] for e in flow(realm, BROWSER_FLOW)["authenticationExecutions"]
                     if e.get("flowAlias"))
        flow(realm, forms)["authenticationExecutions"].append(
            {"authenticator": "auth-username-password-form", "requirement": "ALTERNATIVE"})

    cases = {
        "browser flow not phone-otp": (lambda r: r.update(browserFlow="browser"), "browserFlow must be"),
        "direct grant flow left to Keycloak": (lambda r: r.pop("directGrantFlow"), "directGrantFlow must be bound"),
        "reset flow left to Keycloak": (lambda r: r.pop("resetCredentialsFlow"), "resetCredentialsFlow must be bound"),
        "registration flow not denying": (
            lambda r: r.update(registrationFlow=BROWSER_FLOW), "registrationFlow must be bound"),
        "first broker login left to Keycloak": (
            lambda r: r.pop("firstBrokerLoginFlow"), "firstBrokerLoginFlow must be bound"),
        "deny flow made optional": (
            lambda r: [e.update(requirement="ALTERNATIVE") for e in flow(r, "deny-all")["authenticationExecutions"]],
            "must be bound to a flow with only"),
        "unique phone validator missing": (
            profile_change(lambda c: phone_attr(c)["validations"].pop(UNIQUE_PHONE_VALIDATOR)),
            UNIQUE_PHONE_VALIDATOR),
        "password form in browser flow": (add_password_form, "auth-username-password-form"),
        "phone-otp disabled": (
            lambda r: [e.update(requirement="DISABLED") for f in r["authenticationFlows"]
                       for e in f["authenticationExecutions"] if e.get("authenticator") == PHONE_OTP_PROVIDER],
            "must contain the phone-otp"),
        "client flow override": (
            lambda r: app(r).update(authenticationFlowBindingOverrides={"browser": "x"}), "flow overrides"),
        "login with email": (lambda r: r.update(loginWithEmailAllowed=True), "loginWithEmailAllowed"),
        "reset password": (lambda r: r.update(resetPasswordAllowed=True), "resetPasswordAllowed"),
        "remember me": (lambda r: r.update(rememberMe=True), "rememberMe"),
        "phone scope on app": (lambda r: app(r)["optionalClientScopes"].append("phone"), "'phone' client scope"),
        "verify profile enabled": (
            lambda r: [a.update(enabled=True) for a in r["requiredActions"] if a["alias"] == "VERIFY_PROFILE"],
            "VERIFY_PROFILE"),
        "update profile missing": (
            lambda r: r.update(requiredActions=[a for a in r["requiredActions"] if a["alias"] != "UPDATE_PROFILE"]),
            "UPDATE_PROFILE"),
        "user credentials": (
            lambda r: r["users"][0].update(credentials=[{"type": "password", "value": "x"}]), "credentials"),
        "duplicate dev phone": (
            lambda r: r["users"][1]["attributes"].update(
                {PHONE_ATTRIBUTE: list(r["users"][0]["attributes"][PHONE_ATTRIBUTE])}), "duplicates user"),
        "invalid dev phone": (
            lambda r: r["users"][0]["attributes"].update({PHONE_ATTRIBUTE: ["+15550100"]}), "valid phone_number"),
        "user profile missing": (
            lambda r: r["components"].pop(USER_PROFILE_COMPONENT), "declarative user profile"),
        "phone pattern changed": (
            profile_change(lambda c: phone_attr(c)["validations"].update(pattern={"pattern": ".*"})),
            "validated with the pattern"),
        "phone editable by user": (
            profile_change(lambda c: phone_attr(c)["permissions"].update(edit=["admin", "user"])),
            "admins only"),
        "email required": (
            profile_change(lambda c: next(a for a in c["attributes"] if a["name"] == "email")
                           .update(required={"roles": ["user"]})),
            "email must not be required"),
        "unmanaged attributes on": (
            profile_change(lambda c: c.update(unmanagedAttributePolicy="ENABLED")), "unmanaged attributes"),
        "email default scope": (lambda r: app(r)["defaultClientScopes"].append("email"), "'email'"),
        "profile default scope": (lambda r: app(r)["defaultClientScopes"].append("profile"), "'profile'"),
        "offline_access default scope": (
            lambda r: app(r)["defaultClientScopes"].append(OFFLINE_SCOPE), "only be an optional"),
        "offline_access on another client": (
            lambda r: r["clients"].append({"clientId": "other", "publicClient": True,
                                           "optionalClientScopes": [OFFLINE_SCOPE]}),
            "allowed only on"),
        "offline max lifespan disabled": (
            lambda r: r.update(offlineSessionMaxLifespanEnabled=False), "offlineSessionMaxLifespanEnabled"),
        "offline max lifespan too long": (
            lambda r: r.update(offlineSessionMaxLifespan=MAX_OFFLINE_LIFESPAN + 1), "offlineSessionMaxLifespan"),
        "wildcard redirect": (
            lambda r: app(r)["redirectUris"].append("http://localhost:3000/*"), "wildcard"),
        "inexact redirect": (
            lambda r: app(r).update(redirectUris=["http://localhost:3000/auth/callback/x",
                                                  "com.acme.schoolplatform:/oauth2redirect"]),
            "redirectUris must be exactly"),
        "direct access grant": (
            lambda r: app(r).update(directAccessGrantsEnabled=True), "directAccessGrantsEnabled"),
        "full scope allowed": (lambda r: app(r).update(fullScopeAllowed=True), "fullScopeAllowed"),
        "offline_access as a realm default scope": (
            lambda r: r["defaultDefaultClientScopes"].append(OFFLINE_SCOPE),
            "defaultDefaultClientScopes must not contain"),
        "offline_access as a realm optional scope": (
            lambda r: r["defaultOptionalClientScopes"].append(OFFLINE_SCOPE),
            "defaultOptionalClientScopes must not contain"),
        "realm default scopes left to Keycloak": (
            lambda r: r.pop("defaultOptionalClientScopes"),
            "defaultOptionalClientScopes must be set explicitly"),
    }
    failures = []
    clean = violations(base)
    if clean:
        failures.append(f"committed realm should pass but has: {clean}")
    for name, (change, expected) in cases.items():
        found = violations(mutate(change))
        if not any(expected in message for message in found):
            failures.append(f"{name}: expected a violation containing {expected!r}, got {found}")
    if failures:
        print("check-keycloak-realm self-test FAILED:", file=sys.stderr)
        for message in failures:
            print(f"  - {message}", file=sys.stderr)
        return 1
    print(f"check-keycloak-realm self-test: OK ({len(cases)} negative cases + committed realm)")
    return 0


def main() -> int:
    if sys.argv[1:] == ["--self-test"]:
        return self_test()
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_REALM
    try:
        realm = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"check-keycloak-realm: cannot read {path}: {exc}", file=sys.stderr)
        return 1
    check_realm(realm)
    if errors:
        print(f"check-keycloak-realm: {len(errors)} violation(s) in {path}:", file=sys.stderr)
        for message in errors:
            print(f"  - {message}", file=sys.stderr)
        return 1
    print(f"check-keycloak-realm: OK ({path.relative_to(ROOT) if path.is_relative_to(ROOT) else path})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
