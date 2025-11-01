enum AttendanceNotificationType {
  lateWarning,
  absentAlert,
  attendanceReminder,
  reportReady;

  String get displayName {
    switch (this) {
      case AttendanceNotificationType.lateWarning:
        return 'Late Warning';
      case AttendanceNotificationType.absentAlert:
        return 'Absent Alert';
      case AttendanceNotificationType.attendanceReminder:
        return 'Attendance Reminder';
      case AttendanceNotificationType.reportReady:
        return 'Report Ready';
    }
  }

  String get iconName {
    switch (this) {
      case AttendanceNotificationType.lateWarning:
        return 'warning';
      case AttendanceNotificationType.absentAlert:
        return 'error';
      case AttendanceNotificationType.attendanceReminder:
        return 'notifications';
      case AttendanceNotificationType.reportReady:
        return 'description';
    }
  }
}

class AttendanceNotificationEntity {
  final String id;
  final String userId;
  final AttendanceNotificationType type;
  final String title;
  final String message;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime? sentAt;
  final DateTime createdAt;

  const AttendanceNotificationEntity({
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

  bool get isUnread => !isRead;
  bool get isSent => sentAt != null;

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

  factory AttendanceNotificationEntity.fromJson(Map<String, dynamic> json) {
    return AttendanceNotificationEntity(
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

  AttendanceNotificationEntity copyWith({
    String? id,
    String? userId,
    AttendanceNotificationType? type,
    String? title,
    String? message,
    Map<String, dynamic>? data,
    bool? isRead,
    DateTime? sentAt,
    DateTime? createdAt,
  }) {
    return AttendanceNotificationEntity(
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
  String toString() {
    return 'AttendanceNotificationEntity(id: $id, userId: $userId, type: $type, title: $title, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AttendanceNotificationEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
