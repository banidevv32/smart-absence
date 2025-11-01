class UserEntity {
    final String id;
    final String email;
    final String name;
    final String phone;
    final String? photoUrl;
    final DateTime createdAt;
    final DateTime updatedAt;
    final String role;
    
    UserEntity({
        required this.id,
        required this.email,
        required this.name,
        required this.phone,
        this.photoUrl,
        required this.createdAt,
        required this.updatedAt,
        required this.role,
    });
}