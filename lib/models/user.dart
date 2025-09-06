import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

enum UserRole { endUser, receiver }

@JsonSerializable()
class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}