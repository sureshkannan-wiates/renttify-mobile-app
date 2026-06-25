import 'dart:convert';

class User {
  final String id;
  final String phoneNumber;
  final String countryCode;
  final String? name;
  final String? email;
  final String jwtToken;

  User({
    required this.id,
    required this.phoneNumber,
    required this.countryCode,
    this.name,
    this.email,
    required this.jwtToken,
  });

  factory User.fromAuthResponse({
    required dynamic data,
    required String jwtToken,
  }) {
    return User(
      id: data['id'] as String,
      phoneNumber: data['phoneNumber'] as String,
      countryCode: data['countryCode'] as String,
      name: data['name'] as String?,
      email: data['email'] as String?,
      jwtToken: jwtToken,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'phoneNumber': phoneNumber,
      'countryCode': countryCode,
      'name': name,
      'email': email,
      'jwtToken': jwtToken,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      phoneNumber: map['phoneNumber'] as String,
      countryCode: map['countryCode'] as String,
      name: map['name'] as String?,
      email: map['email'] as String?,
      jwtToken: map['jwtToken'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) =>
      User.fromMap(json.decode(source) as Map<String, dynamic>);
}
