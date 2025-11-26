// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

class AuthResponce extends Equatable {
  final bool status;
  final String accessToken;
  final String refreshToken;
  final double expiresInSec;
  final UserModel user;

  const AuthResponce({
    required this.status,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresInSec,
    required this.user,
  });

  @override
  List<Object?> get props => [
    accessToken,
    status,
    refreshToken,
    expiresInSec,
    user,
  ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'expires_in_sec': expiresInSec,
      'user': user.toMap(),
    };
  }

  factory AuthResponce.fromMap(Map<String, dynamic> map) {
    return AuthResponce(
      status: map['status'] as bool,
      accessToken: map['access_token'] as String,
      refreshToken: map['refresh_token'] as String,
      expiresInSec: map['expires_in_sec'] as double,
      user: UserModel.fromMap(map['user'] as Map<String, dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory AuthResponce.fromJson(String source) =>
      AuthResponce.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserModel extends Equatable {
  final int id;
  final String? roleId;
  final String? role;
  final String? firstName;
  final String? lastName;
  final String? profileImageUrl;

  const UserModel({
    required this.id,
    required this.roleId,
    required this.role,
    required this.firstName,
    required this.lastName,
    required this.profileImageUrl,
  });

  @override
  List<Object?> get props => [
    id,
    role,
    roleId,
    firstName,
    lastName,
    profileImageUrl,
  ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'role_id': roleId,
      'role': role,
      'first_name': firstName,
      'last_name': lastName,
      'profile_image_url': profileImageUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int,
      roleId: map['role_id'],
      role: map['role'],
      firstName: map['first_name'],
      lastName: map['last_name'],
      profileImageUrl: map['profile_image_url'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
