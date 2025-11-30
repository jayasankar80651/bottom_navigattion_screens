import 'package:bottom_navigationbar_example/chatscreen.dart';
import 'package:bottom_navigationbar_example/community_screen.dart';
import 'package:bottom_navigationbar_example/create_screen.dart';
import 'package:bottom_navigationbar_example/home_Screen.dart';
import 'package:bottom_navigationbar_example/inbox_screen.dart';
import 'package:flutter/material.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int selectedIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
    CommunityScreen(),
    CreateScreen(),
    ChatScreen(),
    InboxScreen(),
  ];
  void ItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: ItemTapped,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: "communities",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "create"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chat"),
          BottomNavigationBarItem(icon: Icon(Icons.inbox), label: "Inbox"),
        ],
      ),
    );
  }
}
