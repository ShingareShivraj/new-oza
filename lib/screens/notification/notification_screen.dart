import 'package:flutter/material.dart';
import 'package:oza/screens/notification/notification_viewmodel.dart';
import 'package:stacked/stacked.dart';
import '../../themes/app_bar_logo.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<NotificationViewModel>.reactive(
      viewModelBuilder: () => NotificationViewModel(),
      onViewModelReady: (model) => model.initialise(),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: const Text('Notifications'),
          backgroundColor: Colors.blueAccent,
          actions: [
            LogoContainer(),
            SizedBox(width: 15),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0), // Added padding around the entire body
            child: ListView.separated(
              separatorBuilder: (context, builder) {
                return const Divider();
              },
              shrinkWrap: true,
              itemCount: model.notification.length,
              itemBuilder: (context, index) {
                final notification = model.notification[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4, // Adding a shadow for better separation
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 16.0, // Adjust vertical padding
                      horizontal: 20.0, // Adjust horizontal padding
                    ),
                    title: Text(
                      notification.subject ?? "",
                      style: TextStyle(
                        fontSize: 18, // Slightly smaller font for better fit
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent[800], // Darker shade of red
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          notification.description ?? "",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 14, // Slightly smaller font for subtitle
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatDate(notification.creation ?? DateTime.now().toString()),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12, // Smaller font for the date
                          ),
                        ),
                      ],
                    ),
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Icon(
                        Icons.notifications,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String creation) {
    // Convert the creation string to a DateTime object and format it
    final dateTime = DateTime.parse(creation);
    return "${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}";
  }
}
