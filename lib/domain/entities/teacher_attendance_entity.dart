class TeacherAttendanceEntity {
  final String id;
  final String teacherId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double? latitude;
  final double? longitude;
  final String status; // 'present', 'late', 'absent', 'excused'
  final String? notes;
  final String? faceId;
  final Map<String, dynamic>? deviceInfo;
  final String? locationName;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TeacherAttendanceEntity({
    required this.id,
    required this.teacherId,
    required this.checkInTime,
    this.checkOutTime,
    this.latitude,
    this.longitude,
    required this.status,
    this.notes,
    this.faceId,
    this.deviceInfo,
    this.locationName,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPresent => status == 'present';
  bool get isLate => status == 'late';
  bool get isAbsent => status == 'absent';
  bool get isExcused => status == 'excused';

  Duration? get workingDuration {
    if (checkOutTime != null) {
      return checkOutTime!.difference(checkInTime);
    }
    return null;
  }

  bool get isCheckedOut => checkOutTime != null;
}
