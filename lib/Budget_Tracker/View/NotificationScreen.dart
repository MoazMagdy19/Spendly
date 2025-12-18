import 'package:flutter/material.dart';
import 'package:flutter_ui_design/Budget_Tracker/Utils/color.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: TextStyle(color: secondary),  // Make the title text white
        ),
        backgroundColor: gray70,  // Custom primary color
        elevation: 0,
      ),
      backgroundColor: gray,  // Custom background color
      body: ListView.builder(
        itemCount: 10,  // Example number of notifications
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            color: gray70,  // Custom card background color
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(color: border, width: 1),  // Border customization
            ),
            child: ListTile(
              leading: Icon(Icons.notifications, color: secondary),  // Custom icon color
              title: Text(
                'Notification #$index',
                style: TextStyle(color: secondary),  // White title text color
              ),
              subtitle: Text(
                'This is a sample notification message.',
                style: TextStyle(color: gray40),  // Custom subtitle color
              ),
              trailing: Icon(Icons.arrow_forward_ios, color: gray30),  // Custom trailing icon color
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on Notification #$index')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
