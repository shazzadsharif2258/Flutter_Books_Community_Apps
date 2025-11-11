import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    return Scaffold(
      body: Center(
        child: Obx(() {
          final u = c.user.value;
          if (u == null) {
            return const CircularProgressIndicator();
          }
          if (u.emailVerified) {
            return const Text('Verified. Redirecting...');
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Please verify your email.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: (){},
                child: const Text(
                  'Resend verification email',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: (){},
                child: const Text('I verified, refresh'),
              ),
            ],
          );
        }),
      ),
    );
  }
}
