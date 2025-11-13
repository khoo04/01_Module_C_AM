import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:module_c_am/models/country_model.dart';

class EconomicController extends GetxController {
  final isLoading = true.obs;
  final countries = <CountryModel>[].obs;

  final top3Name = <String>[].obs;

  Future<void> loadEconomicData() async {
    final client = http.Client();
    try {
      final res =
          await client.get(Uri.parse("http://localhost:8081/api/economy"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data =
            List<Map<String, dynamic>>.from(decodedRes['data']['countries']);

        final top3Data =
            List<Map<String, dynamic>>.from(decodedRes['data']['top3GDP']);

        final t3Name = top3Data.map((e) => e['name'].toString()).toList();

        final countriesData =
            data.map((e) => CountryModel.fromJson(e)).toList();

        countries.assignAll(countriesData);
        top3Name.assignAll(t3Name);
        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }
}
