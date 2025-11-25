import 'user_role.dart';

class UserModel {
  final String uid;
  final String email;
  final String name;
  final UserRole role;
  final List<String> enrolledCourses;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.role,
    required this.enrolledCourses,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      email: map['email'],
      name: map['name'],
      role: UserRole.values.byName(map['role']),
      enrolledCourses: List<String>.from(map['enrolledCourses'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'role': role.name,
      'enrolledCourses': enrolledCourses,
    };
  }
}
