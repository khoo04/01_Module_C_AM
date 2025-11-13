import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/controllers/economic_controller.dart';
import 'package:module_c_am/styles/app_style.dart';

class EconomicPage extends StatefulWidget {
  const EconomicPage({super.key});

  @override
  State<EconomicPage> createState() => _EconomicPageState();
}

class _EconomicPageState extends State<EconomicPage> {
  late final _controller = Get.find<EconomicController>();

  @override
  void initState() {
    super.initState();
    _controller.loadEconomicData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Economic Dashboard"),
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
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Economic Dashboard",
                    style: AppStyle.bold.copyWith(
                      fontSize: 34,
                    ),
                  ),
                  Text(
                    "ASEAN Economic Highlights (2025)",
                    style: AppStyle.normal.copyWith(
                      color: Colors.grey,
                      fontSize: 24,
                    ),
                   ),
                  Expanded(
                    child: Card(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12.0),
                          ),
                        ),
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "GDP Comparison",
                              style: AppStyle.bold.copyWith(fontSize: 24),
                            ),
                            Expanded(
                              child: Row(
                                spacing: 16.0,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  _controller.countries.length,
                                  (index) {
                                    final country =
                                        _controller.countries[index];

                                    final top3 = _controller.top3Name;

                                    int isTop = top3.indexWhere(
                                        (element) => element == country.name);

                                    Color color = Colors.blue;

                                    if (isTop == 0) {
                                      color = Colors.yellow;
                                    } else if (isTop == 1) {
                                      color = Colors.grey;
                                    } else {
                                      if (isTop == 2) {
                                        color = Colors.brown;
                                      }
                                    }
                                    return Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        AnimatedContainer(
                                          duration: const Duration(seconds: 2),
                                          width: 50,
                                          color: color,
                                          height: (country.gdp / 3000) * 300,
                                        ),
                                        Text(country.code),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
