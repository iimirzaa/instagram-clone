import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.username,
    required super.email,

  });

  Map<String, dynamic> toMap() => {
        'uid': id,
        'username': username,
        'email': email,
     
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        id: map['uid'] as String,
        username: map['username'] as String,
        email: map['email'] as String,
       
      );
  factory UserModel.fromFirebaseUser(User user) => UserModel(
        id: user.uid,
        username: user.displayName ?? '',
        email: user.email ?? '',
      );
}
