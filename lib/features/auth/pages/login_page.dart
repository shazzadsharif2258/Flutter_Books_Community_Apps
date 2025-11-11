import 'package:book_shop/resouces/constants/constants.dart';
import 'package:book_shop/resouces/components/custom_button.dart';
import 'package:book_shop/resouces/components/label_field.dart';

import 'package:book_shop/resouces/utils/responsive.dart';
import 'package:book_shop/resouces/utils/utils.dart';
import 'package:book_shop/features/auth/pages/signup_page.dart';
import 'package:book_shop/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with TickerProviderStateMixin {
  final formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final c = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    final maxWidth = Responsive.isTablet
        ? 500.0
        : double.infinity;
    final horizontalPadding = Responsive.isTablet
        ? 32.0
        : 24.0;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              Responsive.h(0.3),
              horizontalPadding,
              Responsive.h(1.5),
            ),
            child: AnimatedSize(
              curve: Curves.easeInOut,

              duration: const Duration(milliseconds: 300),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final logoHeight =
                            (constraints.maxHeight * 0.12)
                                .clamp(60.0, 120.0);
                        return SizedBox(
                          height: logoHeight,
                          child: Image.asset(
                            Constants.bookLogo,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    ),

                    Text(
                      "Welcome Back Books\nLovers!",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: Responsive.h(1)),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(
                          15,
                        ),
                        borderRadius: BorderRadius.circular(
                          30,
                        ),
                      ),
                      height: 60,
                      width: double.infinity,
                      child: Obx(
                        () => Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.center,
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            CustomButton(
                              loading: false,
                              title: 'Login',
                              height: 38,
                              width: 150,
                              textColor: c.isLogin.value
                                  ? Colors.white
                                  : const Color.fromARGB(
                                      255,
                                      3,
                                      104,
                                      244,
                                    ),
                              filled: c.isLogin.value,
                              onPress: () {
                                c.toggleLogin(true);
                              },
                            ),
                            SizedBox(width: 10),
                            CustomButton(
                              loading: false,
                              title: 'Signup',
                              height: 38,
                              width: 150,
                              textColor: !c.isLogin.value
                                  ? Colors.white
                                  : const Color.fromARGB(
                                      255,
                                      3,
                                      104,
                                      244,
                                    ),
                              filled:
                                  c.isLogin.value == false,
                              onPress: () {
                                c.toggleLogin(false);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.h(2)),
                    Obx(
                      () => AnimatedCrossFade(
                        duration: const Duration(
                          milliseconds: 300,
                        ),
                        firstCurve: Curves.easeInOut,
                        secondCurve: Curves.easeInOut,
                        crossFadeState: c.isLogin.value
                            ? CrossFadeState.showFirst
                            : CrossFadeState.showSecond,
                        firstChild: Column(
                          children: [
                            LabeledField(
                              label: 'Email Adress',
                              controller: emailController,
                              hint: 'abc@example.com',
                              validator: Utils.emailIsValid,
                            ),
                            SizedBox(
                              height: Responsive.h(1),
                            ),
                            LabeledField(
                              label: 'Password',
                              controller:
                                  passwordController,
                              hint: '••••••••••',
                              validator:
                                  Utils.passwordIsValid,
                            ),
                            Obx(
                              () => Row(
                                children: [
                                  Checkbox(
                                    value:
                                        c.rememberme.value,
                                    onChanged: (v) =>
                                        c.rememberme.value =
                                            v ?? false,
                                    activeColor:
                                        AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(
                                            6,
                                          ),
                                    ),
                                    materialTapTargetSize:
                                        MaterialTapTargetSize
                                            .shrinkWrap,
                                  ),
                                  const Text(
                                    'Remember Me',
                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      color: AppColors
                                          .textLight,
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      'Forgot Password',
                                      style: TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                        color: AppColors
                                            .textLight,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(
                              height: Responsive.h(1.5),
                            ),
                            CustomButton(
                              loading: c.loading.value,
                              title: 'Login',
                              height: 56,
                              width: double.infinity,
                              textColor: Colors.white,
                              filled: true,
                              onPress: () {
                                if (!formKey.currentState!
                                    .validate()) {
                                  return;
                                }
                                c.signInWithEmail(
                                  email: emailController
                                      .text
                                      .trim(),
                                  password:
                                      passwordController
                                          .text
                                          .trim(),
                                );
                              },
                            ),
                          ],
                        ),
                        secondChild: SignupPage(),
                      ),
                    ),

                    SizedBox(height: Responsive.h(2)),
                    Center(
                      child: Text(
                        "OR",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.h(2)),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: c.loading.value
                            ? null
                            : c.signInWithGoogle,
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(8),
                          ),
                          side: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        icon: Image.asset(
                          'assets/google.png',
                          height: 24,
                          width: 24,
                        ),
                        label: Text(
                          "Sign In with Google",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
