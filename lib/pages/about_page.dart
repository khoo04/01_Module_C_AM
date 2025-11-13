import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/controllers/about_controller.dart';
import 'package:module_c_am/styles/app_style.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  late final _controller = Get.find<AboutController>();

  @override
  void initState() {
    super.initState();
    _controller.loadAboutData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Abouts"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Obx(() {
          if (_controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            child: Column(
              spacing: 8.0,
              children: List.generate(_controller.abouts.length, (index) {
                final about = _controller.abouts[index];
                return ExpansionTile(
                  onExpansionChanged: (value) {},
                  title: Text(about.title),
                  backgroundColor: Colors.white,
                  initiallyExpanded: false,
                  collapsedBackgroundColor: Colors.white,
                  collapsedShape: RoundedRectangleBorder(
                    side: const BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  childrenPadding: const EdgeInsets.all(16.0),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  children: [
                    Image.network(
                      about.imageUrl,
                      width: double.infinity,
                      height: 150,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      about.title,
                      style: AppStyle.bold.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      about.body,
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}
