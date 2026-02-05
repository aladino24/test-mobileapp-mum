import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:livo_project/themes/apps_color.dart';
import '../controllers/cuti_controller.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class RiwayatCutiView extends StatelessWidget {
  RiwayatCutiView({super.key});

  final CutiController cutiController = Get.put(CutiController());

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    cutiController.fetchCuti();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Riwayat Cuti',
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

    return Dismissible(
      key: Key(cuti.id.toString()), // pastikan unik
      direction: DismissDirection.endToStart, // geser dari kanan ke kiri
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        return await showDialog(
          context: context,
            builder: (context) => AlertDialog(
              title: const Text('Konfirmasi'),
              content: const Text('Apakah kamu yakin ingin menghapus pengajuan cuti ini?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Batal'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Hapus', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        },
        onDismissed: (direction) {
          cutiController.deleteCuti(cuti.id.toString()); 
          Get.snackbar('Berhasil', 'Pengajuan cuti dihapus',
              backgroundColor: Colors.green, colorText: Colors.white);
        },
        child: Card(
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
            onTap: () {},
          ),
        ),
      );
    },
  );

      }),
    );
  }
}
