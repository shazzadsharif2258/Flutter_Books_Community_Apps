import 'package:flutter/material.dart';

class ArrowBackButton extends StatelessWidget {
  final VoidCallback onPress;
  const ArrowBackButton({super.key, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: Color(0xFFF3F4F6),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
        ),
        onPressed: (onPress),
      ),
    );
  }
}
