import '../../domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final String phone;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? role;

  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phone: json['phone'],
      photoUrl: json['photo_url'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      role: json['role'] ?? 'user',
    );
  }

  UserEntity toDomain() {
    return UserEntity(
      id: id,
      email: email,
      name: name,
      phone: phone,
      photoUrl: photoUrl,
      createdAt: createdAt,
      updatedAt: updatedAt,
      role: role ?? 'user',
    );
  }

  UserEntity toEntity() {
    return toDomain();
  }
}
