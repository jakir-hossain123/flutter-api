class User {
  final int id;
  final String name;
  final String email;
  final String username;

  User ({
    required this.name,
    required this.email,
    required this.id,
    required this.username
});
  factory User.fromJson(Map<String,dynamic>json){
    return User(
      username: json['username'],
        name: json['name'],
        email: json['email'],
        id: json['id']);


  }
}