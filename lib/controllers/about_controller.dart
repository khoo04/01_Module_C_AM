import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:module_c_am/models/about_model.dart';

class AboutController extends GetxController {
  final isLoading = true.obs;
  final abouts = <AboutModel>[].obs;

  Future<void> loadAboutData() async {
    final client = http.Client();
    try {
      final res = await client.get(Uri.parse("http://localhost:8081/api/about"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data = List<Map<String, dynamic>>.from(decodedRes['data']);

        final aData = data.map((e) => AboutModel.fromJson(e)).toList();

        abouts.assignAll(aData);
        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }
}
