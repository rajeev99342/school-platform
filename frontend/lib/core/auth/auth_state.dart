import 'package:flutter/foundation.dart';

/// Client-side key of one signed-in session (ADR-021). A sign-out, an
/// expiry or a new sign-in creates a new key, which resets every user- and
/// school-scoped provider. Never used for authorization, never logged.
@immutable
class SessionKey {
  const SessionKey({
    required this.issuer,
    required this.subject,
    required this.epoch,
  });

  final String issuer;
  final String subject;
  final int epoch;

  @override
  bool operator ==(Object other) =>
      other is SessionKey &&
      other.issuer == issuer &&
      other.subject == subject &&
      other.epoch == epoch;

  @override
  int get hashCode => Object.hash(issuer, subject, epoch);

  @override
  String toString() => 'SessionKey(<redacted>, epoch: $epoch)';
}

/// Why the user is signed out; selects the banner on the sign-in screen.
enum SignedOutReason {
  /// Never signed in on this device/tab, or nothing to restore.
  none,

  /// The user signed out.
  signedOut,

  /// The session expired or was revoked (refresh refused, repeated 401).
  expired,

  /// Sign-in could not be completed (provider unreachable, rejected
  /// response, or a 401 straight after a fresh sign-in).
  failed,
}

/// Session state. It never contains tokens.
sealed class AuthState {
  const AuthState();
}

/// Start-up: looking for a stored session or processing a redirect.
final class AuthRestoring extends AuthState {
  const AuthRestoring();
}

final class SignedOut extends AuthState {
  const SignedOut(this.reason);

  final SignedOutReason reason;

  @override
  bool operator ==(Object other) =>
      other is SignedOut && other.reason == reason;

  @override
  int get hashCode => reason.hashCode;

  @override
  String toString() => 'SignedOut($reason)';
}

/// Interactive sign-in in progress (browser open, or navigating on web).
final class Authenticating extends AuthState {
  const Authenticating();
}

final class SignedIn extends AuthState {
  const SignedIn(this.key, {this.accessExpiry});

  final SessionKey key;

  /// Monotonic deadline of the access token (time since app start), or null
  /// when unknown. Not a wall-clock time.
  final Duration? accessExpiry;

  @override
  String toString() => 'SignedIn($key)';
}
