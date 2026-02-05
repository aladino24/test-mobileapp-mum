import 'package:flutter/material.dart';
import 'package:livo_project/modules/activities/widgets/curveappbarclipper.dart';
import 'package:livo_project/modules/activities/widgets/activity_header.dart';
import 'package:livo_project/themes/apps_color.dart';
import 'package:intl/intl.dart';

class ActivityView extends StatelessWidget {
  const ActivityView({super.key});



  String formatDateTime(String dateTimeStr) {
    final dateTime = DateTime.parse(dateTimeStr);
    return DateFormat('EEEE, d MMM yyyy • HH:mm').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: Column(
        children: [
          Stack(
            children: [
              ClipPath(
                clipper: CurvedAppBarClipper(),
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppsColors.primaryColor,
                        AppsColors.primaryColor.withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      child: ActivityHeader(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
       
        
        ],
      ),
    );
  }
}
