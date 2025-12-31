class User {
  final int id;
  final String name;
  final String email;
  final String username;
  final String phone;

  User ({
    required this.name,
    required this.email,
    required this.id,
    required this.username,
    required this.phone
});
  factory User.fromJson(Map<String,dynamic>json){
    return User(
      username: json['username'],
        name: json['name'],
        email: json['email'],
        id: json['id'],
        phone: json['phone']
    );



  }
}