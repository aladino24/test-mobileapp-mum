import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:livo_project/modules/home/controllers/home_controller.dart';
import 'package:livo_project/modules/main/widgets/task_item_card.dart';
import 'package:livo_project/themes/apps_color.dart';
import 'package:badges/badges.dart' as badges;

import '../../cuti/views/cuti_form_page.dart';
import '../../cuti/views/monitoring_cuti_page.dart';
import '../../cuti/views/riwayat_cuti_page.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);
    final homeController = Get.put(HomeController());
    int notificationCount = 5;

    return Scaffold(
      backgroundColor: AppsColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppsColors.primaryColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Welcome back,",
                    style:
                        TextStyle(color: AppsColors.whiteColor, fontSize: 14)),
                Obx(() => Text(
                  homeController.name.value,
                  style: textTheme.titleLarge?.copyWith(
                    color: AppsColors.whiteColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                )),

              ],
            ),
          ],
        ),
        actions: [
           IconButton(
          icon: badges.Badge(
            badgeContent: Text(
              '$notificationCount',
              style: const TextStyle(color: Colors.white, fontSize: 9),
            ),
            showBadge: notificationCount > 0,
            position: badges.BadgePosition.topEnd(top: -4, end: -4),
            badgeStyle: const badges.BadgeStyle(
              badgeColor: Colors.redAccent,
              padding: EdgeInsets.all(5),
            ),
            child: const Icon(Icons.notifications, color: AppsColors.primaryAlmostWhiteColor),
          ),
          onPressed: (){},
        )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Cuti...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Sisanya bisa discroll
          Obx(() => Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 
                  const SizedBox(height: 30),


                  if (homeController.role.value.toLowerCase() == 'pelaksana') ...[
                     Text("Daftar Menu",
                      style: textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                        TaskItemCard(
                          title: "Ajukan Cuti",
                          time: "Pelaksana",
                          icon: Iconsax.people,
                          color: AppsColors.primaryColor,
                          onTap: () {
                            Get.to(() => CutiFormPage());
                          },
                        ),
                      TaskItemCard(
                          title: "Riwayat Cuti",
                          time: "Pelaksana",
                          icon: Iconsax.paintbucket,
                          color: Colors.deepOrange,
                          onTap: () {
                            Get.to(() => RiwayatCutiView());
                          },
                      ),
                      const SizedBox(height: 20),
                  ]else ...[
                      Text("Daftar Menu",
                        style: textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 12),
                        TaskItemCard(
                            title: "Monitoring Cuti",
                            time: "Kepala Bagian",
                            icon: Iconsax.eye,
                            color: Colors.teal,
                            onTap: (){
                              Get.to(() => MonitoringCutiPage());
                            },
                        ),
                        const SizedBox(height: 20),
                  ],

                 

               

          

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),)
        ],
      ),
    );
  }
}
