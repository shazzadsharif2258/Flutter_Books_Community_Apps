import 'package:book_shop/resouces/components/custom_button.dart';
import 'package:book_shop/resouces/components/label_field.dart';
import 'package:book_shop/resouces/utils/responsive.dart';
import 'package:book_shop/resouces/utils/utils.dart';
import 'package:book_shop/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();
  final c = Get.find<AuthController>();
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  final TextEditingController nameController =
      TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          LabeledField(
            label: 'Email Adress',
            controller: emailController,
            hint: 'abc@example.com',
            validator: Utils.emailIsValid,
          ),
          SizedBox(height: Responsive.h(1)),
          LabeledField(
            label: 'Name',
            controller: nameController,
            hint: 'John Doe',
            validator: Utils.nameValid,
          ),
          SizedBox(height: Responsive.h(1)),
          LabeledField(
            label: 'Password',
            controller: passwordController,
            hint: '••••••••••',
            validator: Utils.passwordIsValid,
          ),
          SizedBox(height: Responsive.h(1)),
          LabeledField(
            label: 'Confirm Password',
            controller: confirmPasswordController,
            hint: '••••••••••',
            validator: ((v) => Utils.confirmPassvalid(
              v,
              passwordController.text.toString(),
            )),
          ),
          SizedBox(height: Responsive.h(1.5)),

          Obx(
            () => CustomButton(
              loading: c.loading.value,
              title: 'Sign Up',
              height: 56,
              width: double.infinity,
              textColor: Colors.white,
              filled: true,
              onPress: () {
                if (!formKey.currentState!.validate())
                  return;
                c.signUpWithEmail(
                  email: emailController.text.trim(),
                  password: passwordController.text.trim(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
