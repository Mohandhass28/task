import 'package:flutter/material.dart';
import 'package:flutter_task/presentation/auth/controller/auth_controller.dart';
import 'package:flutter_task/presentation/auth/page/login_page.dart';
import 'package:flutter_task/presentation/home/home_page.dart';
import 'package:get/get.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      body: Obx(
        () {
          if (authController.isAuthenticated) {
            return HomePage();
          }
          return LoginPage();
        },
      ),
    );
  }
}
