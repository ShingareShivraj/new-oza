import 'package:flutter/material.dart';
import 'package:oza/services/call_services.dart';
import '../router.router.dart';

Widget myDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        // Drawer Header
        DrawerHeader(
          decoration: BoxDecoration(
            color: Colors.white, // White background for the header
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)), // Rounded corners at the bottom
          ),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png', // Your logo
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Toll Free No.9890979797',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Home Button
        ListTile(
          leading: const Icon(Icons.home, color: Colors.black),
          title: const Text(
            'Home',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          onTap: () {
            Navigator.pushNamed(context, Routes.homeScreen);
          },
        ),
        // New Arrivals Button
        ListTile(
          leading: const Icon(Icons.new_releases, color: Colors.black),
          title: const Text(
            'New Arrivals',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          onTap: () {
            Navigator.pushNamed(context, Routes.newArrivalScreen,
               );
          },
        ),
        // Send Enquiry Button
        ListTile(
          leading: const Icon(Icons.send, color: Colors.black),
          title: const Text(
            'Send Enquiry',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          onTap: () {
            Navigator.pushNamed(context, Routes.formScreen,
                arguments: const FormScreenArguments(items: []));
          },
        ),

        const Divider(
          color: Colors.black26,
          thickness: 1,
          indent: 15,
          endIndent: 15,
        ),
        // About Us Button
        ListTile(
          leading: const Icon(Icons.info, color: Colors.black),
          title: const Text(
            'About Us',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          onTap: () {
            Navigator.pushNamed(context, Routes.companyInfoView);
          },
        ),
        // Get Catalog Button
        ListTile(
          leading: const Icon(Icons.book, color: Colors.black),
          title: const Text(
            'Get Catalog',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          onTap: () {
            CallsAndMessagesService().launchInWebView(Uri.parse(
                'https://drive.google.com/file/d/1FfQkrYc5AAVh_Stj4wbEikZ7URfenuT0/view'));
          },
        ),
        // Adds space at the bottom of the Drawer
      ],
    ),
  );
}
