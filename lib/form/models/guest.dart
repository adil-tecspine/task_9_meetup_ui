import 'dart:convert';

import 'package:equatable/equatable.dart';

class Guest extends Equatable {
  final int id;
  final String name;
  final String email;
  final String profilePictureUrl;

  const Guest({
    required this.id,
    required this.name,
    required this.email,
    required this.profilePictureUrl,
  });

  @override
  String toString() {
    return 'Guest(id: $id, name: $name, email: $email, profilePictureUrl: $profilePictureUrl)';
  }

  @override
  List<Object> get props => [id, name, email, profilePictureUrl];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profilePictureUrl': profilePictureUrl,
    };
  }

  factory Guest.fromMap(Map<String, dynamic> map) {
    return Guest(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      profilePictureUrl: map['profilePictureUrl'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Guest.fromJson(String source) => Guest.fromMap(json.decode(source));
}
