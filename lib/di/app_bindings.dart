// lib/app/di/app_bindings.dart

import 'package:get/get.dart';
import '../domain/repositories/auth_repositories.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../features/auth/controller/auth_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Repository
    Get.put<AuthRepository>(
      AuthRepositoryImpl(),
      permanent: true,
    );

    // Controller
    Get.put<AuthController>(
      AuthController(
        authRepository: Get.find<AuthRepository>(),
      ),
      permanent: true,
    );
  }
}
