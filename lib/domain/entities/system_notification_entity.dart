class SystemNotificationEntity {
  final String id;
  final String userId;
  final String type;
  final String title;
  final String message;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime? sentAt;
  final DateTime createdAt;

  const SystemNotificationEntity({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    required this.data,
    required this.isRead,
    this.sentAt,
    required this.createdAt,
  });

  SystemNotificationEntity copyWith({
    String? id,
    String? userId,
    String? type,
    String? title,
    String? message,
    Map<String, dynamic>? data,
    bool? isRead,
    DateTime? sentAt,
    DateTime? createdAt,
  }) {
    return SystemNotificationEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      data: data ?? this.data,
      isRead: isRead ?? this.isRead,
      sentAt: sentAt ?? this.sentAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SystemNotificationEntity &&
        other.id == id &&
        other.userId == userId &&
        other.type == type &&
        other.title == title &&
        other.message == message &&
        other.data == data &&
        other.isRead == isRead &&
        other.sentAt == sentAt &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        type.hashCode ^
        title.hashCode ^
        message.hashCode ^
        data.hashCode ^
        isRead.hashCode ^
        sentAt.hashCode ^
        createdAt.hashCode;
  }

  @override
  String toString() {
    return 'SystemNotificationEntity(id: $id, userId: $userId, type: $type, title: $title, message: $message, data: $data, isRead: $isRead, sentAt: $sentAt, createdAt: $createdAt)';
  }
}
