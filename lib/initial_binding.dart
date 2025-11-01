import 'package:get/get.dart';
import 'package:smart_absence/data/repositories/auth_repository.dart';
import 'package:smart_absence/domain/repositories/auth_repository.dart';
import 'package:smart_absence/core/network/api_client.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final apiClient = ApiClient.instance;
    Get.lazyPut<IAuthRepository>(() => AuthRepository(apiClient), fenix: true);
  }
}
