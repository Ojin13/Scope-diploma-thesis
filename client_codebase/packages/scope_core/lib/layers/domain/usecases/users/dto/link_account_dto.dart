sealed class LinkMethod {
  const LinkMethod();
}

class LinkWithEmail extends LinkMethod {
  const LinkWithEmail({
    required this.email,
    required this.password,
    required this.userName,
  });

  final String email;
  final String password;
  final String userName;
}

class LinkWithGoogle extends LinkMethod {
  const LinkWithGoogle();
}

class LinkWithApple extends LinkMethod {
  const LinkWithApple();
}
