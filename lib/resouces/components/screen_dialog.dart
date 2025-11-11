
import 'package:book_shop/resouces/components/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onContinue;
  final Image? image;
  final bool mode;
  const ScreenDialog({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onContinue,
    this.image,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final isWide = w > 420;
    return Center(
      child: SingleChildScrollView(
        child: Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(24),
          ),
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    splashRadius: 22,
                    icon: const Icon(
                      Icons.close,
                      color: Color(0xFF94A3B8),
                    ),
                    onPressed: Get.back,
                  ),
                ),

                SizedBox(
                  height: isWide ? 180 : 160,
                  child: mode
                      ? Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: isWide ? 150 : 130,
                              height: isWide ? 150 : 130,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(
                                  0xFFE9F1FF,
                                ),
                              ),
                            ),
                            Container(
                              width: isWide ? 120 : 115,
                              height: isWide ? 120 : 115,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(
                                  0xFFF3F7FF,
                                ),
                              ),
                            ),
                            Container(
                              width: isWide ? 72 : 64,
                              height: isWide ? 72 : 64,
                              decoration:
                                  const BoxDecoration(
                                    color: Color(
                                      0xFF2563EB,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                            _Star(
                              offset: const Offset(
                                -90,
                                -40,
                              ),
                            ),
                            _Star(
                              offset: const Offset(95, -25),
                            ),
                            _Star(
                              offset: const Offset(-95, 35),
                            ),
                            _Star(
                              offset: const Offset(90, 45),
                            ),
                            _Star(
                              offset: const Offset(
                                10,
                                -120,
                              ),
                            ),
                          ],
                        )
                      : image,
                ),
                SizedBox(height: 6),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  loading: false,
                  title: 'Continue',
                  height: 56,
                  width: double.infinity,
                  onPress: onContinue,
                  textColor: Colors.white,
                  filled: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Star extends StatelessWidget {
  final Offset offset;
  const _Star({required this.offset});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      child: const Icon(
        Icons.star_rounded,
        size: 16,
        color: Color(0xFF1E40AF),
      ),
    );
  }
}
