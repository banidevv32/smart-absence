import '../../domain/entities/attendance_notification_entity.dart';

class AttendanceNotificationModel {
  final String id;
  final String userId;
  final AttendanceNotificationType type;
  final String title;
  final String message;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime? sentAt;
  final DateTime createdAt;

  const AttendanceNotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.message,
    required this.data,
    this.isRead = false,
    this.sentAt,
    required this.createdAt,
  });

  factory AttendanceNotificationModel.fromJson(Map<String, dynamic> json) {
    return AttendanceNotificationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: AttendanceNotificationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => AttendanceNotificationType.attendanceReminder,
      ),
      title: json['title'] as String,
      message: json['message'] as String,
      data: Map<String, dynamic>.from(json['data'] as Map),
      isRead: json['is_read'] as bool? ?? false,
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
      'type': type.name,
      'title': title,
      'message': message,
      'data': data,
      'is_read': isRead,
      'sent_at': sentAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  AttendanceNotificationEntity toDomain() {
    return AttendanceNotificationEntity(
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

  factory AttendanceNotificationModel.fromDomain(
      AttendanceNotificationEntity entity) {
    return AttendanceNotificationModel(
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
}
