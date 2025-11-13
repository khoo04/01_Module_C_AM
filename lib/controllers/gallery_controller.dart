import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:module_c_am/models/gallery_model.dart';

class GalleryController extends GetxController {
  final isLoading = true.obs;
  final gallery = <GalleryModel>[].obs;

  Future<void> loadGalleryData() async {
    final client = http.Client();
    try {
      final res =
          await client.get(Uri.parse("http://localhost:8081/api/gallery"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data =
            List<Map<String, dynamic>>.from(decodedRes['data']['items']);
        final gData = data.map((e) => GalleryModel.fromJson(e)).toList();

        gallery.assignAll(gData);
        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }

  Future<void> loadFavourites() async {
    final client = http.Client();
    try {
      final res =
          await client.get(Uri.parse("http://10.0.2.2:8081/api/gallery"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data =
            List<Map<String, dynamic>>.from(decodedRes['data']['items']);
        final gData = data.map((e) => GalleryModel.fromJson(e)).toList();

        gallery.assignAll(gData);
        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }
}
