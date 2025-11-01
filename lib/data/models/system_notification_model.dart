import '../../domain/entities/system_notification_entity.dart';

class SystemNotificationModel extends SystemNotificationEntity {
  const SystemNotificationModel({
    required super.id,
    required super.userId,
    required super.type,
    required super.title,
    required super.message,
    required super.data,
    required super.isRead,
    super.sentAt,
    required super.createdAt,
  });

  factory SystemNotificationModel.fromJson(Map<String, dynamic> json) {
    return SystemNotificationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      data: Map<String, dynamic>.from(json['data'] as Map),
      isRead: json['is_read'] as bool,
      sentAt: json['sent_at'] != null
          ? DateTime.parse(json['sent_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type,
      'title': title,
      'message': message,
      'data': data,
      'is_read': isRead,
      'sent_at': sentAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory SystemNotificationModel.fromEntity(SystemNotificationEntity entity) {
    return SystemNotificationModel(
      id: entity.id,
      userId: entity.userId,
      type: entity.type,
      title: entity.title,
      message: entity.message,
      data: entity.data,
      isRead: entity.isRead,
      sentAt: entity.sentAt,
      createdAt: entity.createdAt,
    );
  }

  SystemNotificationEntity toEntity() {
    return SystemNotificationEntity(
      id: id,
      userId: userId,
      type: type,
      title: title,
      message: message,
      data: data,
      isRead: isRead,
      sentAt: sentAt,
      createdAt: createdAt,
    );
  }
}
