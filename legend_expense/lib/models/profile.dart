/// The user profile. Also holds the login credentials.
class Profile {
  String name;
  String email;
  String username;
  String phone;
  String password;

  Profile({
    required this.name,
    required this.email,
    required this.username,
    required this.phone,
    required this.password,
  });
}
