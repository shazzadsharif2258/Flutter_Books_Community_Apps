// lib/app/navigation/app_pages.dart

import 'package:get/get.dart';
import '../features/auth/pages/login_page.dart';
import '../features/auth/pages/signup_page.dart';
import '../features/auth/pages/splash_page.dart';
import '../features/auth/pages/verufy_email_page.dart';
import '../features/home/pages/home_page.dart';
import 'app_routes.dart';
import '../di/app_bindings.dart';

class AppPages {
  static const initial = AppRoutes.login;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: AppBindings(), // Initial bindings
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupPage(),
    ),
    GetPage(
      name: AppRoutes.verify,
      page: () => const VerifyEmailPage(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),
  ];
}
