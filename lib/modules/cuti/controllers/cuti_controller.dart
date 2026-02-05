import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../../../data/models/cuti_model.dart';

class CutiController extends GetxController {
  var reasonController = ''.obs;
  var startDate = DateTime.now().obs;
  var endDate = DateTime.now().obs;
  var isLoading = false.obs;

  var cutiList = <CutiModel>[].obs;

  final String baseUrl = 'https://698346059c3efeb892a521ff.mockapi.io/api/v1/leave';


  Future<void> fetchCuti() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? '';

      final res = await http.get(Uri.parse(baseUrl));

      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        

        cutiList.value = data
            .where((e) => (e['userid'] ?? '').toString() == userId)
            .map<CutiModel>((e) => CutiModel.fromJson(e))
            .toList();

      } else {
        Get.snackbar(
          'Error',
          'Gagal mengambil data cuti',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

   Future<void> fetchCutiAll() async {
    isLoading.value = true;
    try {
      final res = await http.get(Uri.parse(baseUrl));

      if (res.statusCode == 200) {
        final List data = json.decode(res.body);

        cutiList.value = data
            .map<CutiModel>((e) => CutiModel.fromJson(e))
            .toList();

      } else {
        Get.snackbar(
          'Error',
          'Gagal mengambil data cuti',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

Future<void> updateStatus(String id, String status) async {
  try {
    isLoading.value = true;

    final res = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'status': status},
    );

    if (res.statusCode == 200) {
      Get.snackbar(
        'Success',
        'Status cuti diperbarui menjadi $status',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await fetchCutiAll();
    } else {
      throw Exception('Gagal memperbarui status');
    }
  } catch (e) {
    Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
  } finally {
    isLoading.value = false;
  }
}


 Future<void> submitCuti() async {
  isLoading.value = true;
  try {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? '';

      final body = {
        'userid': userId,
        'reason': reasonController.value,
        'status': 'Menunggu',
        'tanggalmulai': startDate.value.toIso8601String(),
        'tanggalselesai': endDate.value.toIso8601String(),
        'createdAt': DateTime.now().toIso8601String(),
      };

      final res = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body,
      );

      print(res.body);

      if (res.statusCode == 201 || res.statusCode == 200) {
        Get.snackbar(
          'Success',
          'Pengajuan cuti berhasil',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        reasonController.value = '';
        startDate.value = DateTime.now();
        endDate.value = DateTime.now();

        await fetchCuti(); 
      } else {
        throw Exception('Gagal membuat cuti');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> updateCuti(CutiModel cuti) async {
    isLoading.value = true;
    try {
      final res = await http.put(
        Uri.parse('$baseUrl/${cuti.id}'),
        body: json.encode(cuti.toJson()),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (res.statusCode == 200) {
        Get.snackbar('Success', 'Cuti berhasil diupdate', backgroundColor: Colors.green, colorText: Colors.white);
        await fetchCuti();
      } else {
        throw Exception('Gagal update cuti');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteCuti(String id) async {
    isLoading.value = true;
    try {
      final res = await http.delete(Uri.parse('$baseUrl/$id'));
      if (res.statusCode == 200) {
        Get.snackbar('Success', 'Cuti berhasil dihapus', backgroundColor: Colors.green, colorText: Colors.white);
        await fetchCuti();
      } else {
        throw Exception('Gagal menghapus cuti');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }


  String formatTanggal(DateTime date) {
    return DateFormat('EEE, d MMM yyyy').format(date); 
  }


}
