class SystemAuditLogEntity {
  final String id;
  final String userId;
  final String action;
  final String resourceType;
  final String resourceId;
  final Map<String, dynamic> oldValues;
  final Map<String, dynamic> newValues;
  final String ipAddress;
  final String userAgent;
  final String? errorMessage;
  final String status;
  final DateTime createdAt;

  const SystemAuditLogEntity({
    required this.id,
    required this.userId,
    required this.action,
    required this.resourceType,
    required this.resourceId,
    required this.oldValues,
    required this.newValues,
    required this.ipAddress,
    required this.userAgent,
    this.errorMessage,
    required this.status,
    required this.createdAt,
  });

  SystemAuditLogEntity copyWith({
    String? id,
    String? userId,
    String? action,
    String? resourceType,
    String? resourceId,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
    String? ipAddress,
    String? userAgent,
    String? errorMessage,
    String? status,
    DateTime? createdAt,
  }) {
    return SystemAuditLogEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      resourceType: resourceType ?? this.resourceType,
      resourceId: resourceId ?? this.resourceId,
      oldValues: oldValues ?? this.oldValues,
      newValues: newValues ?? this.newValues,
      ipAddress: ipAddress ?? this.ipAddress,
      userAgent: userAgent ?? this.userAgent,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SystemAuditLogEntity &&
        other.id == id &&
        other.userId == userId &&
        other.action == action &&
        other.resourceType == resourceType &&
        other.resourceId == resourceId &&
        other.oldValues == oldValues &&
        other.newValues == newValues &&
        other.ipAddress == ipAddress &&
        other.userAgent == userAgent &&
        other.errorMessage == errorMessage &&
        other.status == status &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        action.hashCode ^
        resourceType.hashCode ^
        resourceId.hashCode ^
        oldValues.hashCode ^
        newValues.hashCode ^
        ipAddress.hashCode ^
        userAgent.hashCode ^
        errorMessage.hashCode ^
        status.hashCode ^
        createdAt.hashCode;
  }

  @override
  String toString() {
    return 'SystemAuditLogEntity(id: $id, userId: $userId, action: $action, resourceType: $resourceType, resourceId: $resourceId, oldValues: $oldValues, newValues: $newValues, ipAddress: $ipAddress, userAgent: $userAgent, errorMessage: $errorMessage, status: $status, createdAt: $createdAt)';
  }
}
