enum AccountType { teacher, student }

enum AccountStatus { active, inactive }

class AccountEntity {
  final String id;
  final String name;
  final String role;
  final AccountType type;
  final AccountStatus status;
  final String? imageUrl;
  final DateTime lastActive;
  final String? specialization; // For teachers: subject, For students: class
  final String? email;
  final String? phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  AccountEntity({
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

  String get formattedLastActive {
    final now = DateTime.now();
    final difference = now.difference(lastActive);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit lalu';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} jam lalu';
    } else {
      return '${difference.inDays} hari lalu';
    }
  }

  String get displayRole {
    if (type == AccountType.teacher) {
      return 'Guru $specialization';
    } else {
      return 'Kelas $specialization';
    }
  }
}
