import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_19_safaraz/Models/login_model.dart';
import 'package:pas_19_safaraz/routes.dart';

class LoginController extends GetxController {
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();
  var isLoading = false.obs;

  var loginModel = Rxn<LoginModel>();

  void login() async {
    if (txtPassword.text.toString().isEmpty ||
        txtUsername.text.toString().isEmpty) {
      Get.snackbar("Error", "Username dan Password tidak boleh kosong");
    } else {
      try {
        isLoading.value = true;

        final url = Uri.parse("https://mediadwi.com/api/latihan/login");

        final response = await http.post(
          url,
          body: {
            "username": txtUsername.text.toString(),
            "password": txtPassword.text.toString(),
          },
        );

        isLoading.value = false;
        if (response.statusCode == 200) {

          loginModel.value = loginModelFromJson(response.body);
          if (loginModel.value?.status == true) {
            Get.snackbar("Berhasil", loginModel.value!.message.toString());
            Get.offNamed(Routes.mainMenuPage);
          } else {
            Get.snackbar("Gagal", loginModel.value!.message.toString());
          }
        } else {
          Get.snackbar("Gagal", "Terjadi kesalahan pada internet");
        }
      } catch (e) {
        Get.snackbar("Gagal", e.toString());
      }
    }
  }
}
