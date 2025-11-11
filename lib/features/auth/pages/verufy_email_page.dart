import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../controller/auth_controller.dart';

class VerifyEmailPage extends StatelessWidget {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    final email = c.user.value?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify your email'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'We sent a verification email to:',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              SelectableText(
                email,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Please click the link in your inbox.',
              ),
              const SizedBox(height: 24),

              if (c.error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    c.error.value,
                    style: const TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ),

              Row(
                children: [
                  ElevatedButton(
                    onPressed: c.loading.value
                        ? null
                        : () async {
                            await c.resendEmailVerification();
                            if (!context.mounted) return;
                            if (c.error.isEmpty) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Verification email sent',
                                  ),
                                ),
                              );
                            }
                          },
                    child: c.loading.value
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child:
                                CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                          )
                        : const Text('Resend email'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: c.loading.value
                        ? null
                        : () async {
                            await c
                                .refreshUser(); // reloads Firebase user
                            if (!context.mounted) return;
                            // Router will auto-redirect once verified; this is here just for clarity:
                            if (Get.find<AuthController>()
                                    .user
                                    .value
                                    ?.emailVerified ==
                                true) {
                              context.go('/');
                            }
                          },
                    child: const Text(
                      'I verified, refresh',
                    ),
                  ),
                ],
              ),

              const Spacer(),
              TextButton(
                onPressed: () async {
                  await c.signOut();
                  if (!context.mounted) return;
                  context.go('/login');
                },
                child: const Text('Sign out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
