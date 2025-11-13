import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:module_c_am/models/user_model.dart';

class AccountController extends GetxController {
  final isLoading = true.obs;
  final isAuth = false.obs;

  final token = "".obs;
  final currentUser = Rx<UserModel?>(null);

  Future<void> login(String email, String password) async {
    final client = http.Client();
    try {
      final res = await client.post(
          Uri.parse(
            "http://localhost:8081/api/users/signin",
          ),
          body: {"email": email, "password": password});

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);

        final data = Map<String, dynamic>.from(decodedRes['data']);

        token.value = data['auth_token'] as String;

        currentUser.value = UserModel.fromJson(data['user']);

        isAuth.value = true;
      }
      isLoading.value = false;
    } finally {
      client.close();
    }
  }

  void signOut() {
    isAuth.value = false;
    currentUser.value = null;
  }

  Future<void> getFavourites() async {
    final client = http.Client();
    try {
      final res = await client
          .get(Uri.parse("http://10.0.2.2:8081/api/diary/collection"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data =
            List<Map<String, dynamic>>.from(decodedRes['data']['items']);

        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }
}
