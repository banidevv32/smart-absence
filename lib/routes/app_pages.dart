import 'package:get/get.dart';
import '../presenter/account/bindings/account_binding.dart';
import '../presenter/account/views/account_view.dart';
import '../presenter/attendance/bindings/attendance_binding.dart';
import '../presenter/attendance/bindings/attendance_history_binding.dart';
import '../presenter/attendance/views/attendance_history_view.dart';
import '../presenter/attendance/views/attendance_view.dart';
import '../presenter/augmentation/bindings/augmentation_detail_binding.dart';
import '../presenter/augmentation/bindings/augmentation_history_binding.dart';
import '../presenter/augmentation/views/augmentation_detail_view.dart';
import '../presenter/augmentation/views/augmentation_history_view.dart';
import '../presenter/auth/bindings/login_binding.dart';
import '../presenter/auth/bindings/registration_binding.dart';
import '../presenter/auth/views/login_view.dart';
import '../presenter/auth/views/registration_view.dart';
import '../presenter/main/bindings/main_binding.dart';
import '../presenter/main/views/main_view.dart';
import '../presenter/schedule/bindings/schedule_binding.dart';
import '../presenter/schedule/views/schedule_view.dart';
import '../presenter/subject/bindings/subject_edit_binding.dart';
import '../presenter/subject/views/subject_edit_view.dart';
import '../presenter/super_admin/bindings/super_admin_main_binding.dart';
import '../presenter/super_admin/views/super_admin_main_view.dart';
import '../presenter/teacher/bindings/teacher_main_binding.dart';
import '../presenter/teacher/views/teacher_main_view.dart';
import '../presenter/splash/bindings/splash_binding.dart';
import '../presenter/splash/views/splash_view.dart';
import '../presenter/profile/bindings/profile_binding.dart';
import '../presenter/profile/views/profile_view.dart';
import '../core/bindings/session_binding.dart';
import '../core/middleware/auth_middleware.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.registration,
      page: () => const RegistrationView(),
      binding: RegistrationBinding(),
    ),
    GetPage(
      name: Routes.main,
      page: () => const MainView(),
      binding: MainBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.attendance,
      page: () => const AttendanceView(),
      binding: AttendanceBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.attendanceHistory,
      page: () => const AttendanceHistoryView(),
      binding: AttendanceHistoryBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.augmentationDetail,
      page: () => const AugmentationDetailView(),
      binding: AugmentationDetailBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.augmentationHistory,
      page: () => const AugmentationHistoryView(),
      binding: AugmentationHistoryBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.schedule,
      page: () => const ScheduleView(),
      binding: ScheduleBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.subjectEdit,
      page: () => const SubjectEditView(),
      binding: SubjectEditBinding(),
      middlewares: [TeacherMiddleware()],
    ),
    GetPage(
      name: Routes.account,
      page: () => const AccountView(),
      binding: AccountBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      middlewares: [AuthenticatedMiddleware()],
    ),
    GetPage(
      name: Routes.superAdminMain,
      page: () => const SuperAdminMainView(),
      binding: SuperAdminMainBinding(),
      middlewares: [AdminMiddleware()],
    ),
    GetPage(
      name: Routes.teacherMain,
      page: () => const TeacherMainView(),
      binding: TeacherMainBinding(),
      middlewares: [TeacherMiddleware()],
    ),
  ];
}
