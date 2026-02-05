import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeController extends GetxController {
  final ScrollController scrollController = ScrollController();
  var name = ''.obs;
  var role = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

 void scrollRight() {
  if (scrollController.hasClients) {
    scrollController.animateTo(
      scrollController.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

 Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    name.value = prefs.getString('name') ?? '';
    role.value = prefs.getString('role') ?? '';
  }


  @override
  void dispose() {
    super.dispose();
    scrollController.dispose();
    
  }
}