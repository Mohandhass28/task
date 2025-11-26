import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task/core/asset/app_images.dart';
import 'package:flutter_task/core/theme/app_color.dart';
import 'package:flutter_task/core/utils/validators.dart';
import 'package:flutter_task/presentation/auth/controller/auth_controller.dart';
import 'package:flutter_task/presentation/auth/widget/buttonWidget/button_widget.dart';
import 'package:flutter_task/presentation/auth/widget/inputWidget/input_widget.dart';
import 'package:get/get.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Obx(() {
          return Column(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: 400,
                  minWidth: MediaQuery.of(context).size.width,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        AppAssets.honeyPatternImages,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Stack(
                          alignment: AlignmentGeometry.center,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              bottom: MediaQuery.of(context).size.height * .152,
                              child: Image.asset(
                                AppAssets.beeImages,
                                fit: BoxFit.fill,
                              ),
                            ),
                            Positioned(
                              bottom: MediaQuery.of(context).size.height * .08,
                              child: Text(
                                "BEE CHEM",
                                style: TextStyle(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        "Welcome Back!",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Text(
                        "Login to your account",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      InputWidget(
                        controller: _emailController,
                        hintText: "Email address",
                        isEmail: true,
                        obscureText: false,
                        validator: Validators.validateEmail,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      InputWidget(
                        controller: _passwordController,
                        hintText: "Password",
                        isEmail: false,
                        obscureText: true,
                        validator: Validators.validatePassword,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Checkbox(
                                activeColor: AppColor.primaryColor,
                                value: authController.isRemember.value,
                                onChanged: (value) {
                                  authController.isRemember(value);
                                },
                              ),
                              Text(
                                "Remember me",
                                style: TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              "FORGET PASSWORD",
                              style: TextStyle(color: AppColor.primaryColor),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      // Display authentication errors
                      if (authController.error.value.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            authController.error.value,
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ButtonWidget(
                        textWidget: authController.isLoading.value
                            ? CircularProgressIndicator(
                                constraints: BoxConstraints(
                                  minHeight: 25,
                                  minWidth: 25,
                                ),
                                color: const Color.fromARGB(255, 7, 3, 5),
                              )
                            : Text(
                                "LOGIN",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                        onTap: () async {
                          authController.error("");

                          if (_formKey.currentState!.validate()) {
                            // Form is valid, proceed with login
                            final email = _emailController.text.trim();
                            final password = _passwordController.text;
                            final isRemember = authController.isRemember.value;

                            await authController.login(
                              email,
                              password,
                              isRemember,
                            );
                            print(authController.error.value);
                          }
                        },
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: Divider()),
                          Text(
                            "OR",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              recognizer: TapGestureRecognizer()..onTap = () {},
                              text: " REGISTER",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                              ),
                            ),
                          ],
                          text: "Don't have an account?",
                          style: TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
