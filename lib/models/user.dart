class User {
  final int id;
  final String name;
  final String email;
  final String username;
  final String cpf;
  final String? phone;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.cpf,
    this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      username: json['username'],
      cpf: json['cpf'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'cpf': cpf,
      'phone': phone,
    };
  }
}

