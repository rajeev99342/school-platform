#!/usr/bin/env python3
"""Lint the local Keycloak realm export against the ADR-014 security baseline.

Usage: scripts/check-keycloak-realm.py [path/to/realm.json]
Default path: infra/keycloak/realm-school-platform.json. Exits 1 on any violation.
Standard library only.

Policy notes:
- The export must contain exactly one client, school-platform-app. Any other client (public or
  confidential) is a violation: the built-in Keycloak clients are created by Keycloak itself and are
  not part of the export, and a second app client would need its own security review.
- Personal-data claims (email, names, username, phone, address) may go into the ID token and
  userinfo only, never into access tokens sent to the API.
- No role or group mappers reach the app client: authorization is application-owned (ADR-011/014).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_REALM = ROOT / "infra" / "keycloak" / "realm-school-platform.json"

APP_CLIENT = "school-platform-app"
API_AUDIENCE = "school-platform-api"
PASSWORD_PLACEHOLDER = "${KC_DEV_USER_PASSWORD}"
EXPECTED_REDIRECTS = {"http://localhost:3000/auth/callback", "com.acme.schoolplatform:/oauth2redirect"}
EXPECTED_ORIGINS = {"http://localhost:3000"}
# Keys whose values are credentials and must never be committed.
PII_SCOPES = {"profile", "email", "phone", "address"}
PII_CLAIMS = {"email", "email_verified", "name", "given_name", "family_name", "middle_name",
              "nickname", "preferred_username", "phone_number", "phone_number_verified", "address",
              "birthdate"}
ROLE_MAPPERS = {"oidc-usermodel-realm-role-mapper", "oidc-usermodel-client-role-mapper",
                "oidc-group-membership-mapper", "oidc-role-name-mapper", "oidc-hardcoded-role-mapper"}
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
        if value != PASSWORD_PLACEHOLDER:
            fail(f"{path}: credential/secret value must be absent or {PASSWORD_PLACEHOLDER}")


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
    assigned = client.get("defaultClientScopes", []) + client.get("optionalClientScopes", [])
    if "offline_access" in assigned:
        fail(f"client {APP_CLIENT}: offline_access must not be a client scope")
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


def check_realm(realm: dict) -> None:
    if realm.get("registrationAllowed") is not False:
        fail("realm: registrationAllowed must be false")
    if realm.get("bruteForceProtected") is not True:
        fail("realm: bruteForceProtected must be true")
    if str(realm.get("sslRequired", "external")).lower() == "none":
        fail("realm: sslRequired must not be none")
    if not isinstance(realm.get("accessTokenLifespan"), int) or realm["accessTokenLifespan"] > 300:
        fail("realm: accessTokenLifespan must be set and at most 300 seconds")

    clients = realm.get("clients", [])
    for client in clients:
        check_uris(client)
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


def main() -> int:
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
