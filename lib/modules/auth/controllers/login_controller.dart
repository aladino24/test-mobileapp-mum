import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/models/user_model.dart';
import '../../../routes/routes_name.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  final String apiUrl =
      'https://698346059c3efeb892a521ff.mockapi.io/api/v1/users';

  Future<void> login() async {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Username dan password wajib diisi',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);

        final users =
            data.map((e) => UserModel.fromJson(e)).toList();

        final user = users.firstWhereOrNull(
          (u) =>
              u.username == usernameController.text &&
              u.password == passwordController.text,
        );

        if (user != null) {
          await _saveUserToLocal(user);

          Get.snackbar(
            'Success',
            'Login berhasil',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );

          Get.offAllNamed(RoutesName.main);
        } else {
          Get.snackbar(
            'Login Gagal',
            'Username atau password salah',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          'Gagal mengambil data user',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _saveUserToLocal(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLogin', true);
    await prefs.setString('userId', user.id);
    await prefs.setString('name', user.name);
    await prefs.setString('username', user.username);
    await prefs.setString('role', user.role);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(RoutesName.login);
  }
}
