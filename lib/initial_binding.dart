import 'package:get/get.dart';
import 'package:smart_absence/core/network/api_client.dart';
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
import '../../domain/repositories/augmentation_repository.dart';
import '../../data/repositories/augmentation_repository_impl.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<ApiClient>(
      () => ApiClient.instance,
      fenix: true,
    );

    // Repositories
    Get.lazyPut<IAuthRepository>(
      () => AuthRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IAttendanceRepository>(
      () => AttendanceRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ISubjectRepository>(
      () => SubjectRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IScheduleRepository>(
      () => ScheduleRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IClassRepository>(
      () => ClassRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ISubjectAnalyticsRepository>(
      () => SubjectAnalyticsRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ITeacherRepository>(
      () => TeacherRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ISuperAdminRepository>(
      () => SuperAdminRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IAccountRepository>(
      () => AccountRepository(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IMainDashboardRepository>(
      () => MainDashboardRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IAugmentationRepository>(
      () => AugmentationRepositoryImpl(Get.find()),
      fenix: true,
    );
  }
}
