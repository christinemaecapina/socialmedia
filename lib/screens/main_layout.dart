import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'message_screen.dart'; // Import the new message screen

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // The screens for the bottom nav. IndexedStack preserves the state of each tab.
  final List<Widget> _screens = [
    const XHomePage(),
    const SearchScreen(),
    const Center(child: Text("Communities Screen", style: TextStyle(color: Colors.white, fontSize: 24))),
    const Center(child: Text("Notifications Screen", style: TextStyle(color: Colors.white, fontSize: 24))),
    const MessageScreen(), // Replaced placeholder with the functional MessageScreen
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: 28,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: "Communities"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: "Messages"),
        ],
      ),
    );
  }
}