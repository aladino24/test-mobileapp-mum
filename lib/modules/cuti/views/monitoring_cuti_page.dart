import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:livo_project/themes/apps_color.dart';
import '../controllers/cuti_controller.dart';

class MonitoringCutiPage extends StatelessWidget {
  MonitoringCutiPage({super.key});

  final CutiController cutiController = Get.put(CutiController());

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    cutiController.fetchCutiAll();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Monitoring Cuti',
          style: textTheme.titleLarge?.copyWith(color: Colors.white),
        ),
        backgroundColor: AppsColors.primaryColor,
      ),
      body: Obx(() {
        if (cutiController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (cutiController.cutiList.isEmpty) {
          return const Center(child: Text('Belum ada pengajuan cuti'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cutiController.cutiList.length,
          itemBuilder: (context, index) {
            final cuti = cutiController.cutiList[index];

            Color statusColor;
            IconData statusIcon;

            switch (cuti.status.toLowerCase()) {
              case 'disetujui':
                statusColor = Colors.green;
                statusIcon = Iconsax.tick_circle;
                break;
              case 'ditolak':
                statusColor = Colors.red;
                statusIcon = Iconsax.close_circle;
                break;
              default: 
                statusColor = Colors.orange;
                statusIcon = Iconsax.timer_1;
            }

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                leading: CircleAvatar(
                  radius: 24,
                  backgroundColor: statusColor.withOpacity(0.2),
                  child: Icon(statusIcon, color: statusColor, size: 24),
                ),
                title: Text(
                  cuti.reason,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  'Mulai: ${cutiController.formatTanggal(cuti.startDate)}\nSelesai: ${cutiController.formatTanggal(cuti.endDate)}\nStatus: ${cuti.status}',
                  style: textTheme.bodySmall?.copyWith(fontSize: 13),
                ),
                trailing: cuti.status.toLowerCase() == 'menunggu'
                    ? PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert),
                        onSelected: (value) async {
                          if (value == 'Disetujui') {
                            await cutiController.updateStatus(cuti.id.toString(), 'Disetujui');
                          } else if (value == 'Ditolak') {
                            await cutiController.updateStatus(cuti.id.toString(), 'Ditolak');
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'Disetujui',
                            child: Text('Disetujui'),
                          ),
                          const PopupMenuItem(
                            value: 'Ditolak',
                            child: Text('Ditolak'),
                          ),
                        ],
                      )
                    : null,
              ),
            );
          },
        );
      }),
    );
  }
}
