import 'package:get/get.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:smart_absence/core/config/mongodb_config.dart';
import 'package:smart_absence/data/repositories/schedule_analytics_repository.dart';
import 'package:smart_absence/data/repositories/schedule_repository.dart';
import '../../../domain/repositories/schedule_repository.dart';
import '../../../domain/repositories/schedule_analytics_repository.dart';
import '../controllers/schedule_controller.dart';

class ScheduleBinding extends Bindings {
  @override
  void dependencies() {

    // Register controller with dependencies
    Get.lazyPut<ScheduleController>(
      () => ScheduleController(
        scheduleRepository: Get.find<IScheduleRepository>(),
        analyticsRepository: Get.find<IScheduleAnalyticsRepository>(),
      ),
    );
  }
}
