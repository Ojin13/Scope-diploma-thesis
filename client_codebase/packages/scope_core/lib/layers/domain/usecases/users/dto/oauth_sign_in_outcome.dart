// Three distinct outcomes of a Google or Apple sign-in so Bloc handlers
// can pattern-match exhaustively.
sealed class OAuthSignInOutcome {
  const OAuthSignInOutcome();
}

// User dismissed the OS dialog. No Firebase session, no local changes.
class OAuthSignInCancelled extends OAuthSignInOutcome {
  const OAuthSignInCancelled();
}

// Backend accepted the signup. Encryption key and HMAC key are stored
// locally; recoveryCode must be shown so the user can recover their key
// on another device.
class OAuthSignInNewUser extends OAuthSignInOutcome {
  const OAuthSignInNewUser({required this.recoveryCode});

  final String recoveryCode;
}

// Returning user (also covers the Firebase-new-but-backend-exists pivot).
// Local user row is hydrated. The caller still has to resolve encryption
// key status before clearing the router gate.
class OAuthSignInExistingUser extends OAuthSignInOutcome {
  const OAuthSignInExistingUser();
}
