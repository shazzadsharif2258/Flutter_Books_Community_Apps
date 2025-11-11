import 'package:book_shop/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(title: const Icon(Icons.home), actions: [
        IconButton(
          onPressed: (){
            c.signOut();
          },
          icon: const Icon(Icons.logout))
      ],),
      body: const Center(
        child: Column(
          children: [
            Text(
              "Home Page",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
