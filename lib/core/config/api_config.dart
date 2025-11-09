class ApiConfig {
  // Base URL untuk REST API - UPDATE INI DENGAN URL API BACKEND ANDA
  static const String baseUrl = 'https://817ff781a896.ngrok-free.app/api/v1';

  // API Endpoints
  static const String authSignIn = '/auth/signin';
  static const String authSignOut = '/auth/signout';
  static const String authRegister = '/auth/register';
  static const String authFaceRecognition = '/auth/face-recognition';
  static const String authGoogle = '/auth/google';
  static const String authMe = '/auth/me';

  // Account Management Endpoints
  static const String accounts = '/accounts';
  static String accountById(String id) => '/accounts/$id';
  static const String accountsStats = '/accounts/stats';

  // Class Management Endpoints
  static const String classes = '/classes';
  static String classById(String id) => '/classes/$id';
  static const String classesByAcademicYear = '/classes/academic-year';
  static const String classesBySemester = '/classes/semester';

  // Schedule Management Endpoints
  static const String schedules = '/schedules';
  static String scheduleById(String id) => '/schedules/$id';
  static const String schedulesBySubject = '/schedules/subject';
  static const String schedulesByTeacher = '/schedules/teacher';
  static const String schedulesByClass = '/schedules/class';
  static const String schedulesByDay = '/schedules/day';
  static const String schedulesToday = '/schedules/today';
  static const String schedulesCurrentActive = '/schedules/current-active';

  // Attendance Endpoints
  static const String attendance = '/attendance';
  static String attendanceById(String id) => '/attendance/$id';
  static const String attendanceByUser = '/attendance/user';
  static const String attendanceBySubject = '/attendance/subject';
  static const String attendanceBySchedule = '/attendance/schedule';
  static const String attendanceToday = '/attendance/today';
  static const String attendanceCheckExists = '/attendance/check-exists';

  // Attendance Analytics Endpoints
  static const String attendanceAnalytics = '/attendance/analytics';
  static const String attendanceAnalyticsUser = '/attendance/analytics/user';
  static const String attendanceAnalyticsClass = '/attendance/analytics/class';
  static const String attendanceAnalyticsCalculate =
      '/attendance/analytics/calculate';

  // Attendance Reports Endpoints
  static const String attendanceReports = '/attendance/reports';
  static String attendanceReportById(String id) => '/attendance/reports/$id';
  static const String attendanceReportsUser = '/attendance/reports/user';
  static const String attendanceReportsGenerate =
      '/attendance/reports/generate';

  // Attendance Notifications Endpoints
  static const String attendanceNotifications = '/attendance/notifications';
  static String attendanceNotificationById(String id) =>
      '/attendance/notifications/$id';
  static const String attendanceNotificationsUser =
      '/attendance/notifications/user';
  static const String attendanceNotificationsMarkRead =
      '/attendance/notifications/mark-read';
  static const String attendanceNotificationsMarkAllRead =
      '/attendance/notifications/mark-all-read';
  static const String attendanceNotificationsUnreadCount =
      '/attendance/notifications/unread-count';

  // Augmentation Session Endpoints
  static const String augmentationSessions = '/augmentation/sessions';
  static String augmentationSessionById(String id) =>
      '/augmentation/sessions/$id';
  static const String augmentationSessionsByUser =
      '/augmentation/sessions/user';
  static const String augmentationSessionsByClass =
      '/augmentation/sessions/class';

  // Augmentation Photo Endpoints
  static const String augmentationPhotos = '/augmentation/photos';
  static String augmentationPhotoById(String id) => '/augmentation/photos/$id';
  static const String augmentationPhotosBySession =
      '/augmentation/photos/session';
  static const String augmentationPhotosBatch = '/augmentation/photos/batch';
  static const String augmentationPhotosBatchStatus =
      '/augmentation/photos/batch/status';

  // Augmentation Technique Endpoints
  static const String augmentationTechniques = '/augmentation/techniques';
  static String augmentationTechniqueById(String id) =>
      '/augmentation/techniques/$id';
  static const String augmentationTechniquesByCategory =
      '/augmentation/techniques/category';

  // Augmentation Analytics Endpoints
  static const String augmentationAnalytics = '/augmentation/analytics';
  static const String augmentationAnalyticsByUser =
      '/augmentation/analytics/user';
  static const String augmentationAnalyticsByClass =
      '/augmentation/analytics/class';
  static const String augmentationSummary = '/augmentation/summary';
  static const String augmentationTechniqueStats =
      '/augmentation/techniques/stats';

  // Augmentation File Management Endpoints
  static const String augmentationUploadPhoto = '/augmentation/upload';
  static const String augmentationDeletePhoto = '/augmentation/photo/delete';
  static const String augmentationDownloadUrl = '/augmentation/photo/download';

  // Augmentation Validation Endpoints
  static const String augmentationValidateFormat =
      '/augmentation/validate/format';
  static const String augmentationValidateResolution =
      '/augmentation/validate/resolution';
  static const String augmentationValidateSession =
      '/augmentation/validate/session';

  // Dashboard Endpoints
  static const String dashboard = '/dashboard';
  static String dashboardByUser(String userId) => '/dashboard/user/$userId';
  static const String dashboardMain = '/dashboard/main';
  static const String dashboardRecentActivities =
      '/dashboard/recent-activities';
  static const String dashboardQuickStats = '/dashboard/quick-stats';
  static const String dashboardUpcomingSchedules =
      '/dashboard/upcoming-schedules';
  static const String dashboardMonthlyStats = '/dashboard/monthly-stats';
  static const String dashboardWeeklyStats = '/dashboard/weekly-stats';
  static const String dashboardTodayAttendance = '/dashboard/today-attendance';
  static const String dashboardAnalytics = '/dashboard/analytics';
  static const String dashboardRefresh = '/dashboard/refresh';

  // Schedule Analytics Endpoints
  static const String scheduleAnalytics = '/schedule/analytics';
  static String scheduleAnalyticsById(String id) => '/schedule/analytics/$id';
  static const String scheduleAnalyticsByUser = '/schedule/analytics/user';
  static const String scheduleAnalyticsByClass = '/schedule/analytics/class';
  static const String scheduleAnalyticsBySubject =
      '/schedule/analytics/subject';
  static const String scheduleAnalyticsCalculate =
      '/schedule/analytics/calculate';
  static const String scheduleAnalyticsDashboardStats =
      '/schedule/analytics/dashboard-stats';
  static const String scheduleAnalyticsClassPerformance =
      '/schedule/analytics/class-performance';
  static const String scheduleAnalyticsTeacherWorkload =
      '/schedule/analytics/teacher-workload';
  static const String scheduleAnalyticsRoomEfficiency =
      '/schedule/analytics/room-efficiency';

  // Schedule Reports Endpoints
  static const String scheduleReports = '/schedule/reports';
  static String scheduleReportById(String id) => '/schedule/reports/$id';
  static const String scheduleReportsByUser = '/schedule/reports/user';
  static const String scheduleReportsGenerate = '/schedule/reports/generate';

  // Schedule Utilization Endpoints
  static const String scheduleUtilization = '/schedule/utilization';
  static const String scheduleUtilizationByRoom = '/schedule/utilization/room';
  static const String scheduleUtilizationByDay = '/schedule/utilization/day';
  static const String scheduleUtilizationByTimeSlot =
      '/schedule/utilization/time-slot';
  static const String scheduleUtilizationCalculate =
      '/schedule/utilization/calculate';

  // Subject Analytics Endpoints
  static const String subjectAnalytics = '/subject/analytics';
  static String subjectAnalyticsById(String id) => '/subject/analytics/$id';
  static const String subjectAnalyticsCalculate =
      '/subject/analytics/calculate';
  static const String subjectAnalyticsByDateRange =
      '/subject/analytics/date-range';
  static const String subjectAnalyticsByClass = '/subject/analytics/class';
  static const String subjectAnalyticsByTeacher = '/subject/analytics/teacher';
  static const String subjectAnalyticsDashboardStats =
      '/subject/analytics/dashboard-stats';
  static const String subjectAnalyticsPerformanceMetrics =
      '/subject/analytics/performance-metrics';
  static const String subjectAnalyticsBatch = '/subject/analytics/batch';
  static const String subjectAnalyticsExport = '/subject/analytics/export';

  // Subject Reports Endpoints
  static const String subjectReports = '/subject/reports';
  static String subjectReportById(String id) => '/subject/reports/$id';
  static const String subjectReportsByUser = '/subject/reports/user';
  static const String subjectReportsGenerate = '/subject/reports/generate';

  // Subject Utilization Endpoints
  static const String subjectUtilization = '/subject/utilization';
  static const String subjectUtilizationCalculate =
      '/subject/utilization/calculate';
  static const String subjectUtilizationByDateRange =
      '/subject/utilization/date-range';
  static const String subjectUtilizationByClass = '/subject/utilization/class';
  static const String subjectUtilizationStats = '/subject/utilization/stats';

  // Subject Management Endpoints
  static const String subjects = '/subjects';
  static String subjectById(String id) => '/subjects/$id';
  static const String subjectsByTeacher = '/subjects/teacher';
  static const String subjectsByClass = '/subjects/class';

  // Teacher Management Endpoints
  static const String teachers = '/teachers';
  static String teacherById(String id) => '/teachers/$id';
  static const String teachersByDepartment = '/teachers/department';
  static const String teacherByUserId = '/teachers/user';

  // Teacher Attendance Endpoints
  static const String teacherAttendance = '/teachers/attendance';
  static String teacherAttendanceById(String id) => '/teachers/attendance/$id';
  static const String teacherAttendanceCheckIn =
      '/teachers/attendance/check-in';
  static const String teacherAttendanceCheckOut =
      '/teachers/attendance/check-out';
  static const String teacherAttendanceToday = '/teachers/attendance/today';
  static const String teacherAttendanceHistory = '/teachers/attendance/history';

  // Teacher Class Management Endpoints
  static const String teacherClasses = '/teachers/classes';
  static String teacherClassById(String id) => '/teachers/classes/$id';
  static const String teacherClassesByAcademicYear =
      '/teachers/classes/academic-year';
  static const String teacherClassesBySemester = '/teachers/classes/semester';
  static const String teacherClassAssign = '/teachers/classes/assign';
  static const String teacherClassUnassign = '/teachers/classes/unassign';

  // Teacher Analytics Endpoints
  static const String teacherAnalytics = '/teachers/analytics';
  static String teacherAnalyticsById(String id) => '/teachers/analytics/$id';
  static const String teacherAnalyticsHistory = '/teachers/analytics/history';
  static const String teacherDashboard = '/teachers/dashboard';
  static const String teacherPerformanceReport = '/teachers/performance-report';

  // Super Admin - System Analytics Endpoints
  static const String systemAnalytics = '/admin/system/analytics';
  static const String systemAnalyticsByDateRange =
      '/admin/system/analytics/date-range';
  static const String systemAnalyticsCalculate =
      '/admin/system/analytics/calculate';

  // Super Admin - System Dashboard Endpoints
  static const String systemDashboard = '/admin/system/dashboard';
  static const String systemDashboardByDateRange =
      '/admin/system/dashboard/date-range';

  // Super Admin - System Reports Endpoints
  static const String systemReports = '/admin/system/reports';
  static String systemReportById(String id) => '/admin/system/reports/$id';
  static const String systemReportsGenerate = '/admin/system/reports/generate';

  // Super Admin - System Notifications Endpoints
  static const String systemNotifications = '/admin/system/notifications';
  static String systemNotificationById(String id) =>
      '/admin/system/notifications/$id';
  static const String systemNotificationsMarkRead =
      '/admin/system/notifications/mark-read';
  static const String systemNotificationsMarkAllRead =
      '/admin/system/notifications/mark-all-read';

  // Super Admin - System Audit Logs Endpoints
  static const String systemAuditLogs = '/admin/system/audit-logs';
  static String systemAuditLogById(String id) => '/admin/system/audit-logs/$id';

  // Super Admin - User Management Endpoints
  static const String adminUsers = '/admin/users';
  static String adminUserById(String id) => '/admin/users/$id';
  static const String adminUsersUpdateRole = '/admin/users/update-role';
  static const String adminUsersActivate = '/admin/users/activate';
  static const String adminUsersDeactivate = '/admin/users/deactivate';

  // Super Admin - System Statistics Endpoints
  static const String systemStatistics = '/admin/system/statistics';
  static const String systemStatisticsByDateRange =
      '/admin/system/statistics/date-range';

  // Super Admin - Data Export Endpoints
  static const String systemDataExport = '/admin/system/export';

  // Super Admin - System Health Endpoints
  static const String systemHealth = '/admin/system/health';

  // Super Admin - System Maintenance Endpoints
  static const String systemMaintenance = '/admin/system/maintenance';

  // Timeout configuration
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';
  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer';
}
