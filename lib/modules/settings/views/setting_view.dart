import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:livo_project/modules/settings/widgets/setting_tile.dart';
import 'package:livo_project/themes/apps_color.dart';

import '../../../routes/routes_name.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(RoutesName.login); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: AppsColors.primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
            width: double.infinity,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pengaturan',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.settings, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView(
              children: [
                const SettingTile(
                  label: 'Pengaturan Akun',
                  icon: Icons.person_outline,
                  iconColor: Colors.green,
                  onTap: null,
                ),

                SettingTile(
                  label: 'Keluar',
                  icon: Icons.logout,
                  iconColor: Colors.black,
                  onTap: _logout,
                ),

                const SizedBox(height: 30),
                const Center(
                  child: Text(
                    'Versi Aplikasi v1.1',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
