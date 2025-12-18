import 'package:flutter/material.dart';
import 'package:flutter_ui_design/Budget_Tracker/Utils/color.dart';
import 'package:flutter_ui_design/Budget_Tracker/View/card_view.dart';
import 'package:flutter_ui_design/Budget_Tracker/View/home_screen.dart';
import 'package:flutter_ui_design/Budget_Tracker/View/spending_and_budgets.dart';
import 'package:flutter_ui_design/Budget_Tracker/View/NotificationScreen.dart';

class AppMainScreen extends StatefulWidget {
  const AppMainScreen({super.key});

  @override
  State<AppMainScreen> createState() => _AppMainScreenState();
}

class _AppMainScreenState extends State<AppMainScreen> {
  int selectedIndex = 0;
  final PageStorageBucket _pageStorageBucket = PageStorageBucket();
  final List<Widget> _tabs = [
    const HomeScreenSpendly(),
    const SpendingAndBudgets(),
    const CardView(),
    const NotificationPage(),  // Add the NotificationPage here
  ];

  void onTabSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gray,
      body: PageStorage(
        bucket: _pageStorageBucket,
        child: _tabs[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: gray, // Bar background
        currentIndex: selectedIndex,
        onTap: onTabSelected,
        selectedItemColor: Colors.white,
        unselectedItemColor: gray30,
        elevation: 8, // Default elevation
        type: BottomNavigationBarType.fixed, // Fixed style with no shape
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "Budgets",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: "Cards",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications), // Notification icon
            label: "Notifications", // Label for Notification
          ),
        ],
      ),
    );
  }
}
