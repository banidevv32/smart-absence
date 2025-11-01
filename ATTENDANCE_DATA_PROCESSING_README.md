# Smart Absence - Attendance Data Processing Schema

Dokumentasi komprehensif untuk skema pengolahan data kehadiran menggunakan Supabase dengan Clean Architecture.

## Overview

Sistem Smart Absence menggunakan arsitektur pengolahan data yang robust yang menangani:

- **Tracking Kehadiran** dengan face recognition dan GPS
- **Analisis Data** real-time dan historis
- **Laporan Kehadiran** otomatis dan manual
- **Notifikasi** sistem yang terintegrasi
- **Validasi Data** yang komprehensif
- **Keamanan** multi-layer

## Arsitektur Sistem

### Clean Architecture Layers

```
lib/
├── core/                           # Core utilities dan konfigurasi
│   ├── config/                     # Konfigurasi Supabase
│   ├── utils/                      # Error handling, validation, response wrappers
│   └── widgets/                    # UI components
├── domain/                         # Business logic layer
│   ├── entities/                   # Core business objects
│   │   ├── attendance_entity.dart
│   │   ├── attendance_analytics_entity.dart
│   │   ├── attendance_report_entity.dart
│   │   └── attendance_notification_entity.dart
│   ├── repositories/               # Abstract repository interfaces
│   │   └── attendance_repository.dart
│   └── failures/                   # Error handling classes
├── data/                          # Data access layer
│   ├── models/                    # Data transfer objects
│   │   ├── attendance_model.dart
│   │   ├── attendance_analytics_model.dart
│   │   ├── attendance_report_model.dart
│   │   └── attendance_notification_model.dart
│   ├── repositories/              # Repository implementations
│   │   └── attendance_repository_enhanced.dart
│   └── datasources/               # Supabase data sources
└── presenter/                     # Presentation layer
    └── attendance/
        ├── controllers/           # Business logic controllers
        │   ├── attendance_controller.dart
        │   └── attendance_data_processing_controller.dart
        ├── views/                 # UI screens
        ├── models/                # Presentation models
        └── bindings/              # Dependency injection
```

## Database Schema

### Tabel Utama

#### 1. attendance

Tabel utama untuk menyimpan data kehadiran dengan fitur keamanan yang enhanced.

```sql
CREATE TABLE attendance (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  schedule_id UUID REFERENCES schedules(id) ON DELETE CASCADE,
  check_in_time TIMESTAMP WITH TIME ZONE NOT NULL,
  check_out_time TIMESTAMP WITH TIME ZONE,
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  status TEXT NOT NULL CHECK (status IN ('present', 'late', 'absent', 'excused')),
  notes TEXT,
  face_id TEXT,
  device_info JSONB,              -- Informasi device untuk keamanan
  ip_address INET,                -- IP address untuk keamanan
  location_accuracy DECIMAL(5, 2), -- Akurasi GPS dalam meter
  is_manual BOOLEAN DEFAULT false, -- Entry manual oleh guru
  approved_by UUID REFERENCES users(id), -- Yang menyetujui entry manual
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

#### 2. attendance_analytics

Tabel untuk menyimpan data analisis kehadiran yang sudah diproses.

```sql
CREATE TABLE attendance_analytics (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  subject_id UUID REFERENCES subjects(id) ON DELETE CASCADE,
  class_id UUID REFERENCES classes(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  total_sessions INTEGER DEFAULT 0,
  present_count INTEGER DEFAULT 0,
  late_count INTEGER DEFAULT 0,
  absent_count INTEGER DEFAULT 0,
  excused_count INTEGER DEFAULT 0,
  attendance_percentage DECIMAL(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, subject_id, class_id, date)
);
```

#### 3. attendance_reports

Tabel untuk menyimpan laporan kehadiran yang dihasilkan.

```sql
CREATE TABLE attendance_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  report_type TEXT NOT NULL CHECK (report_type IN ('daily', 'weekly', 'monthly', 'semester', 'custom')),
  generated_by UUID REFERENCES users(id) ON DELETE CASCADE,
  filters JSONB,                  -- Filter laporan sebagai JSON
  data JSONB,                     -- Data laporan sebagai JSON
  file_path TEXT,                 -- Path file laporan yang dihasilkan
  is_public BOOLEAN DEFAULT false,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

#### 4. attendance_notifications

Tabel untuk menyimpan notifikasi sistem.

```sql
CREATE TABLE attendance_notifications (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  type TEXT NOT NULL CHECK (type IN ('late_warning', 'absent_alert', 'attendance_reminder', 'report_ready')),
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  data JSONB,                     -- Data notifikasi tambahan
  is_read BOOLEAN DEFAULT false,
  sent_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

## Entities dan Models

### AttendanceEntity

Entity utama untuk data kehadiran dengan fitur keamanan yang enhanced.

```dart
class AttendanceEntity {
  final String id;
  final String userId;
  final String subjectId;
  final String scheduleId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final double? latitude;
  final double? longitude;
  final String status;
  final String? notes;
  final String? faceId;
  final Map<String, dynamic>? deviceInfo;
  final String? ipAddress;
  final double? locationAccuracy;
  final bool isManual;
  final String? approvedBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Computed properties
  bool get isLocationValid => 
      latitude != null && 
      longitude != null && 
      locationAccuracy != null && 
      locationAccuracy! <= 100;

  bool get isSecureEntry => 
      faceId != null && 
      !isManual && 
      isLocationValid;
}
```

### AttendanceAnalyticsEntity

Entity untuk data analisis kehadiran.

```dart
class AttendanceAnalyticsEntity {
  final String id;
  final String userId;
  final String subjectId;
  final String classId;
  final DateTime date;
  final int totalSessions;
  final int presentCount;
  final int lateCount;
  final int absentCount;
  final int excusedCount;
  final double attendancePercentage;

  // Computed properties
  bool get isGoodAttendance => attendancePercentage >= 80.0;
  bool get isPoorAttendance => attendancePercentage < 60.0;
  bool get isWarningLevel => attendancePercentage >= 60.0 && attendancePercentage < 80.0;
}
```

## Repository Pattern

### IAttendanceRepository

Interface repository yang mendefinisikan semua operasi data kehadiran.

```dart
abstract class IAttendanceRepository {
  // Basic attendance operations
  Future<Either<Failure, AttendanceEntity>> createAttendance({...});
  Future<Either<Failure, AttendanceEntity>> updateAttendance({...});
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceByUser({...});
  
  // Analytics operations
  Future<Either<Failure, AttendanceAnalyticsEntity>> calculateUserAnalytics({...});
  Future<Either<Failure, List<AttendanceAnalyticsEntity>>> getUserAnalytics({...});
  
  // Report operations
  Future<Either<Failure, AttendanceReportEntity>> generateReport({...});
  Future<Either<Failure, List<AttendanceReportEntity>>> getUserReports({...});
  
  // Notification operations
  Future<Either<Failure, AttendanceNotificationEntity>> createNotification({...});
  Future<Either<Failure, List<AttendanceNotificationEntity>>> getUserNotifications({...});
}
```

## Data Processing Features

### 1. Real-time Attendance Tracking

- **Face Recognition**: Validasi identitas menggunakan face ID
- **GPS Validation**: Pengecekan lokasi dengan akurasi GPS
- **Device Security**: Tracking informasi device untuk keamanan
- **Time Validation**: Validasi waktu kehadiran sesuai jadwal

### 2. Analytics Processing

- **Daily Analytics**: Perhitungan statistik harian
- **Weekly/Monthly Reports**: Laporan periodik otomatis
- **Trend Analysis**: Analisis tren kehadiran
- **Performance Metrics**: Metrik performa siswa dan kelas

### 3. Report Generation

- **Multiple Formats**: Daily, weekly, monthly, semester, custom
- **Filtered Reports**: Laporan dengan filter yang dapat dikustomisasi
- **Export Options**: Export ke berbagai format file
- **Scheduled Reports**: Laporan terjadwal otomatis

### 4. Notification System

- **Late Warnings**: Peringatan keterlambatan
- **Absent Alerts**: Alert untuk ketidakhadiran
- **Reminders**: Pengingat kehadiran
- **Report Notifications**: Notifikasi laporan siap

## Validation System

### AttendanceValidation

Sistem validasi komprehensif untuk data kehadiran.

```dart
class AttendanceValidation {
  static const double maxLocationAccuracy = 100.0; // meters
  static const double maxDistanceFromSchool = 500.0; // meters
  static const Duration maxLateTime = Duration(minutes: 15);
  
  static ValidationResult validateAttendance({
    required double latitude,
    required double longitude,
    required double locationAccuracy,
    required DateTime checkInTime,
    required DateTime scheduleStartTime,
    String? faceId,
    Map<String, dynamic>? deviceInfo,
    String? ipAddress,
    bool isManual = false,
  });
}
```

### Validation Rules

1. **Location Validation**
   - GPS accuracy ≤ 100 meters
   - Distance from school ≤ 500 meters
   - Valid coordinates

2. **Time Validation**
   - Not too early (max 30 minutes before)
   - Not too late (max 15 minutes after)
   - Within class schedule

3. **Security Validation**
   - Face ID required for automatic attendance
   - Device information required
   - IP address tracking

4. **Manual Attendance Validation**
   - Approver information required
   - Detailed reason required
   - Time constraints validation

## Error Handling

### Failure Types

```dart
class NetworkFailure extends Failure {
  NetworkFailure({String? message, String? details});
}

class ServerFailure extends Failure {
  ServerFailure({String? message, String? details, Map<String, dynamic>? metadata});
}

class ValidationFailure extends Failure {
  ValidationFailure({String? message, String? details, Map<String, dynamic>? metadata});
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure({String? message, String? details});
}

class AuthorizationFailure extends Failure {
  AuthorizationFailure({String? message, String? details});
}

class NotFoundFailure extends Failure {
  NotFoundFailure({String? message, String? details});
}
```

### Response Wrapper

```dart
class ResponseWrapper<T> {
  final bool isSuccess;
  final T? data;
  final Failure? failure;
  final String? message;
  final Map<String, dynamic>? metadata;
}
```

## Usage Examples

### Creating Attendance

```dart
final attendanceRepo = Get.find<IAttendanceRepository>();

final result = await attendanceRepo.createAttendance(
  userId: 'user-id',
  subjectId: 'subject-id',
  scheduleId: 'schedule-id',
  latitude: -6.2088,
  longitude: 106.8456,
  faceId: 'face-id',
  deviceInfo: {'platform': 'android', 'model': 'Samsung Galaxy'},
  ipAddress: '192.168.1.1',
  locationAccuracy: 10.0,
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (attendance) => print('Attendance created: ${attendance.id}'),
);
```

### Generating Analytics

```dart
final result = await attendanceRepo.calculateUserAnalytics(
  userId: 'user-id',
  subjectId: 'subject-id',
  classId: 'class-id',
  date: DateTime.now(),
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (analytics) => print('Analytics: ${analytics.attendancePercentage}%'),
);
```

### Creating Reports

```dart
final result = await attendanceRepo.generateReport(
  reportType: AttendanceReportType.weekly,
  filters: {
    'start_date': '2024-01-01',
    'end_date': '2024-01-07',
    'class_id': 'class-id',
  },
  generatedBy: 'user-id',
);
```

## Security Features

### 1. Row Level Security (RLS)

- Users can only view their own attendance
- Teachers can view class attendance
- Admins have full access

### 2. Data Validation

- GPS location validation
- Face recognition validation
- Device information tracking
- IP address logging

### 3. Manual Attendance Approval

- Requires teacher approval
- Detailed reason required
- Time constraints validation
- Audit trail maintained

## Performance Optimization

### 1. Database Indexes

```sql
CREATE INDEX idx_attendance_user_id ON attendance(user_id);
CREATE INDEX idx_attendance_date ON attendance(DATE(check_in_time));
CREATE INDEX idx_attendance_analytics_user_id ON attendance_analytics(user_id);
CREATE INDEX idx_attendance_analytics_date ON attendance_analytics(date);
```

### 2. Caching Strategy

- Analytics data cached for 1 hour
- Report data cached for 24 hours
- User notifications cached for 30 minutes

### 3. Pagination

- All list operations support pagination
- Default limit: 20 items per page
- Configurable limits and offsets

## Monitoring dan Logging

### 1. Error Logging

- All errors logged with context
- Stack traces captured
- User actions tracked

### 2. Performance Monitoring

- Query execution times
- API response times
- Memory usage tracking

### 3. Security Monitoring

- Failed authentication attempts
- Suspicious location patterns
- Device fingerprint changes

## Testing

### 1. Unit Tests

- Entity validation tests
- Repository method tests
- Validation logic tests

### 2. Integration Tests

- Database operations
- API endpoint tests
- End-to-end workflows

### 3. Performance Tests

- Load testing
- Stress testing
- Memory leak detection

## Deployment

### 1. Environment Setup

- Development environment
- Staging environment
- Production environment

### 2. Database Migration

- Schema versioning
- Data migration scripts
- Rollback procedures

### 3. Monitoring Setup

- Error tracking
- Performance monitoring
- Security alerts

## Troubleshooting

### Common Issues

1. **GPS Accuracy Issues**
   - Check device GPS settings
   - Verify location permissions
   - Test in different locations

2. **Face Recognition Failures**
   - Ensure good lighting
   - Check camera permissions
   - Verify face is clearly visible

3. **Network Connectivity**
   - Check internet connection
   - Verify Supabase service status
   - Test with different networks

4. **Database Errors**
   - Check RLS policies
   - Verify user permissions
   - Review query logs

### Debug Mode

Enable debug logging by setting `kDebugMode` to true in your Flutter app.

## Future Enhancements

### 1. Planned Features

- Real-time notifications
- Advanced analytics dashboard
- Machine learning predictions
- Mobile app optimization

### 2. Scalability Improvements

- Database sharding
- CDN integration
- Microservices architecture

### 3. Security Enhancements

- Biometric authentication
- Advanced fraud detection
- Encrypted data storage

## Support

Untuk pertanyaan atau bantuan teknis, silakan hubungi:

- Email: <support@smartabsence.com>
- Documentation: <https://docs.smartabsence.com>
- GitHub Issues: <https://github.com/smartabsence/issues>
