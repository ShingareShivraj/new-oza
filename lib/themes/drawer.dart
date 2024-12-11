import 'dart:io';

import 'package:flutter/material.dart';
import 'package:oza/services/call_services.dart';
import 'package:oza/themes/share_apk.dart';
import 'package:share_plus/share_plus.dart';
import 'package:stacked_services/stacked_services.dart';

import '../router.locator.dart';
import '../router.router.dart';

Widget myDrawer(BuildContext context) {
  return Drawer(
    backgroundColor: Colors.grey.shade100,
    child: Column(
      children: [
        // Drawer Header with Gradient and Rounded Bottom
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    'assets/images/logo.png',
                    scale: 15,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Toll Free No. 9890299999',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // Navigation Items
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              _buildDrawerItem(
                icon: Icons.home,
                label: 'Home',
                onTap: () => Navigator.pushNamed(context, Routes.homeScreen),
              ),
              _buildDrawerItem(
                icon: Icons.new_releases,
                label: 'New Arrivals',
                onTap: () =>
                    Navigator.pushNamed(context, Routes.newArrivalScreen),
              ),
              _buildDrawerItem(
                icon: Icons.send,
                label: 'Send Enquiry',
                onTap: () => Navigator.pushNamed(
                  context,
                  Routes.formScreen,
                  arguments: const FormScreenArguments(items: []),
                ),
              ),
              const Divider(indent: 20, endIndent: 20, thickness: 1),
              _buildDrawerItem(
                icon: Icons.location_on_outlined,
                label: 'Locate the nearest store',
                onTap: () => Navigator.pushNamed(context, Routes.officeLocator),
              ),
              _buildDrawerItem(
                icon: Icons.info_outline,
                label: 'About Us',
                onTap: () =>
                    Navigator.pushNamed(context, Routes.companyInfoView),
              ),
              _buildDrawerItem(
                icon: Icons.book_outlined,
                label: 'Get Catalog',
                onTap: () async {
                  final navigationService = locator<NavigationService>();

                  final result =
                      await navigationService.navigateToFormScreen(items: []);
                  print("result id $result");
                  if (result == true) {
                    // After successful submission, open catalog
                    CallsAndMessagesService().launchInWebView(
                      Uri.parse(
                          'https://drive.google.com/file/d/1FfQkrYc5AAVh_Stj4wbEikZ7URfenuT0/view'),
                    );
                  } else {
                    // User canceled or form failed
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              'Please complete the enquiry form to access the catalog.')),
                    );
                  }
                },
              ),
              _buildDrawerItem(
                  icon: Icons.share,
                  label: 'Share App',
                  onTap: () async {
                    final apkPath = await ApkHelper.getApkPath();

                    if (apkPath != null && File(apkPath).existsSync()) {
                      final file = XFile(apkPath);
                      await SharePlus.instance.share(ShareParams(
                        text: 'Here is my app APK!',
                        files: [file],
                      ));
                    } else {
                      print('APK file not found.');
                    }
                  })
            ],
          ),
        ),
      ],
    ),
  );
}

// 🔹 Reusable Drawer Item Builder
Widget _buildDrawerItem({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black87),
          const SizedBox(width: 16),
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    ),
  );
}
