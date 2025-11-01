import 'package:get/get.dart';
import '../config/mongodb_config.dart';
import '../network/api_client.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/attendance_repository.dart';
import '../../data/repositories/subject_repository.dart';
import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/class_repository.dart';
import '../../data/repositories/subject_analytics_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../domain/repositories/subject_repository.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../../domain/repositories/class_repository.dart';
import '../../domain/repositories/subject_analytics_repository.dart';
import '../../domain/repositories/teacher_repository.dart';
import '../../data/repositories/teacher_repository_impl.dart';
import '../../domain/repositories/super_admin_repository.dart';
import '../../data/repositories/super_admin_repository_impl.dart';
import '../../domain/repositories/account_repository.dart';
import '../../data/repositories/account_repository_impl.dart';
import '../../domain/repositories/main_dashboard_repository.dart';
import '../../data/repositories/main_dashboard_repository_impl.dart';

class DependencyInjection {
  static Future<void> init() async {
    // Initialize MongoDB (untuk repository lain yang masih menggunakan MongoDB)
    await MongoDbConfig.initialize();

    // Get API Client instance (untuk repositories yang menggunakan REST API)
    final apiClient = ApiClient.instance;

    // Repositories
    Get.lazyPut<IAuthRepository>(
      () => AuthRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<IAttendanceRepository>(
      () => AttendanceRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<ISubjectRepository>(
      () => SubjectRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<IScheduleRepository>(
      () => ScheduleRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<IClassRepository>(
      () => ClassRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<ISubjectAnalyticsRepository>(
      () => SubjectAnalyticsRepositoryImpl(apiClient),
      fenix: true,
    );

    Get.lazyPut<ITeacherRepository>(
      () => TeacherRepositoryImpl(apiClient),
      fenix: true,
    );

    Get.lazyPut<ISuperAdminRepository>(
      () => SuperAdminRepositoryImpl(apiClient),
      fenix: true,
    );

    Get.lazyPut<IAccountRepository>(
      () => AccountRepository(apiClient),
      fenix: true,
    );

    Get.lazyPut<IMainDashboardRepository>(
      () => MainDashboardRepositoryImpl(apiClient),
      fenix: true,
    );
  }

  static void reset() {
    Get.reset();
  }

  // Getters for repositories
  static ISubjectAnalyticsRepository getSubjectAnalyticsRepository() {
    return Get.find<ISubjectAnalyticsRepository>();
  }
}
