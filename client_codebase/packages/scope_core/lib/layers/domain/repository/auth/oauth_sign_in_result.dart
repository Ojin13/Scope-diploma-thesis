class OAuthSignInResult {
  OAuthSignInResult({
    required this.isNewUser,
    required this.email,
    required this.displayName,
    this.providerUserId,
  });

  final bool isNewUser;
  final String email;
  final String? displayName;

  // Provider-specific id (e.g. Apple's userIdentifier). Used for
  // credential state checks on app launch.
  final String? providerUserId;
}
