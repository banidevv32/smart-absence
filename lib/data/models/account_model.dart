import '../../domain/entities/account_entity.dart';

class AccountModel {
  final String id;
  final String name;
  final String role;
  final AccountType type;
  final AccountStatus status;
  final String? imageUrl;
  final DateTime lastActive;
  final String? specialization;
  final String? email;
  final String? phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AccountModel({
    required this.id,
    required this.name,
    required this.role,
    required this.type,
    required this.status,
    this.imageUrl,
    required this.lastActive,
    this.specialization,
    this.email,
    this.phone,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'],
      name: json['name'],
      role: json['role'],
      type: AccountType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => AccountType.student,
      ),
      status: AccountStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => AccountStatus.active,
      ),
      imageUrl: json['image_url'],
      lastActive: json['last_active'] != null
          ? DateTime.parse(json['last_active'])
          : DateTime.now(),
      specialization: json['specialization'],
      email: json['email'],
      phone: json['phone'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'type': type.toString().split('.').last,
      'status': status.toString().split('.').last,
      'image_url': imageUrl,
      'last_active': lastActive.toIso8601String(),
      'specialization': specialization,
      'email': email,
      'phone': phone,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  AccountEntity toDomain() {
    return AccountEntity(
      id: id,
      name: name,
      role: role,
      type: type,
      status: status,
      imageUrl: imageUrl,
      lastActive: lastActive,
      specialization: specialization,
      email: email,
      phone: phone,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory AccountModel.fromDomain(AccountEntity entity) {
    return AccountModel(
      id: entity.id,
      name: entity.name,
      role: entity.role,
      type: entity.type,
      status: entity.status,
      imageUrl: entity.imageUrl,
      lastActive: entity.lastActive,
      specialization: entity.specialization,
      email: entity.email,
      phone: entity.phone,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
