class UserRegistrationDto {
  UserRegistrationDto({
    required this.email,
    required this.password,
    required this.userName,
  });
  final String email;
  final String password;
  final String userName;
}
