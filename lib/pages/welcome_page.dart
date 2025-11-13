import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/app_wrapper.dart';
import 'package:module_c_am/styles/app_style.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Get.off(const AppWrapper());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/asean_map.png",
              fit: BoxFit.cover,
              color: Colors.black.withAlpha(120),
              colorBlendMode: BlendMode.srcATop,
            ),
          ),
          Positioned.fill(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/asean_logo_en.png",
                    width: 128,
                    height: 128,
                  ),
                  Text(
                    "ASEAN Summit 2025",
                    style: AppStyle.bold
                        .copyWith(color: Colors.white, fontSize: 48),
                  ),
                  Text(
                    "One Vision, One Identity, One Community",
                    style: AppStyle.normal
                        .copyWith(color: Colors.white, fontSize: 24),
                  ),
                ],
              ),
            ),
          ),
          const Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.arrow_drop_down,
                  color: Colors.white,
                  size: 64,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
