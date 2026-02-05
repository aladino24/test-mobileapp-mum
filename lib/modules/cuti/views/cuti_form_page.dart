import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../themes/apps_color.dart';
import '../controllers/cuti_controller.dart';

class CutiFormPage extends StatelessWidget {
  CutiFormPage({super.key});

  final CutiController controller = Get.put(CutiController());
  final dateFormat = DateFormat('yyyy-MM-dd');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajukan Cuti', style: TextStyle(color: Colors.white),),
        backgroundColor: AppsColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              onChanged: (value) => controller.reasonController.value = value,
              decoration: const InputDecoration(
                labelText: 'Alasan Cuti',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Obx(() => ListTile(
                  title: Text('Tanggal Mulai: ${dateFormat.format(controller.startDate.value)}'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: controller.startDate.value,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) controller.startDate.value = picked;
                  },
                )),
            const SizedBox(height: 10),

            Obx(() => ListTile(
                  title: Text('Tanggal Selesai: ${dateFormat.format(controller.endDate.value)}'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: controller.endDate.value,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) controller.endDate.value = picked;
                  },
                )),
            const SizedBox(height: 30),

            Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value ? null : controller.submitCuti,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppsColors.primaryColor,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Ajukan Cuti', style: TextStyle(color: Colors.white)),
                )),
          ],
        ),
      ),
    );
  }
}
