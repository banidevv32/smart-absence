import '../../domain/entities/system_audit_log_entity.dart';

class SystemAuditLogModel extends SystemAuditLogEntity {
  const SystemAuditLogModel({
    required super.id,
    required super.userId,
    required super.action,
    required super.resourceType,
    required super.resourceId,
    required super.oldValues,
    required super.newValues,
    required super.ipAddress,
    required super.userAgent,
    super.errorMessage,
    required super.status,
    required super.createdAt,
  });

  factory SystemAuditLogModel.fromJson(Map<String, dynamic> json) {
    return SystemAuditLogModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      action: json['action'] as String,
      resourceType: json['resource_type'] as String,
      resourceId: json['resource_id'] as String,
      oldValues: Map<String, dynamic>.from(json['old_values'] as Map),
      newValues: Map<String, dynamic>.from(json['new_values'] as Map),
      ipAddress: json['ip_address'] as String,
      userAgent: json['user_agent'] as String,
      errorMessage: json['error_message'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'action': action,
      'resource_type': resourceType,
      'resource_id': resourceId,
      'old_values': oldValues,
      'new_values': newValues,
      'ip_address': ipAddress,
      'user_agent': userAgent,
      'error_message': errorMessage,
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory SystemAuditLogModel.fromEntity(SystemAuditLogEntity entity) {
    return SystemAuditLogModel(
      id: entity.id,
      userId: entity.userId,
      action: entity.action,
      resourceType: entity.resourceType,
      resourceId: entity.resourceId,
      oldValues: entity.oldValues,
      newValues: entity.newValues,
      ipAddress: entity.ipAddress,
      userAgent: entity.userAgent,
      errorMessage: entity.errorMessage,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }

  SystemAuditLogEntity toEntity() {
    return SystemAuditLogEntity(
      id: id,
      userId: userId,
      action: action,
      resourceType: resourceType,
      resourceId: resourceId,
      oldValues: oldValues,
      newValues: newValues,
      ipAddress: ipAddress,
      userAgent: userAgent,
      errorMessage: errorMessage,
      status: status,
      createdAt: createdAt,
    );
  }
}
