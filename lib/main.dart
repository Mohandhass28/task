import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_task/core/network/dio_client.dart';
import 'package:flutter_task/core/router/app_routes_config.dart';
import 'package:flutter_task/presentation/auth/controller/auth_controller.dart';
import 'package:get/get.dart' show Get, GetMaterialApp, Inst;
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences sharedPref;

void main() async {
  debugPrint = (String? message, {int? wrapWidth}) {};
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  sharedPref = await SharedPreferences.getInstance();
  Get.lazyPut(() {
    final dioClient = DioClient();
    dioClient.initialize();
    return dioClient;
  });

  Get.lazyPut(
    () => AuthController(Get.find<DioClient>(), sharedPref: sharedPref),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      getPages: RouteManager.pages,
    );
  }
}
