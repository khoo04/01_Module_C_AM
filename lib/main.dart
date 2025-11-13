import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/app_wrapper.dart';
import 'package:module_c_am/controllers/about_controller.dart';
import 'package:module_c_am/controllers/account_controller.dart';
import 'package:module_c_am/controllers/economic_controller.dart';
import 'package:module_c_am/controllers/gallery_controller.dart';
import 'package:module_c_am/controllers/video_controller.dart';
import 'package:module_c_am/pages/welcome_page.dart';

void main() {
  Get.lazyPut(() => AboutController());
  Get.lazyPut(() => EconomicController());
  Get.lazyPut(() => GalleryController());
  Get.lazyPut(() => VideoController());
  Get.lazyPut(() => AccountController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      title: 'ASEAN Summit 2025',
      home: WelcomePage(),
    );
  }
}
