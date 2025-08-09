import 'package:flutter/material.dart';
import 'package:login/screens/screen_account.dart';
import 'package:login/screens/screen_camera.dart';
import 'package:login/screens/Screen_home.dart';
import 'package:login/screens/screen_diario.dart';
import 'package:login/services/camera_service.dart';
import 'package:photo_manager/photo_manager.dart';

class ScreenMain extends StatefulWidget {
  const ScreenMain({super.key});

  @override
  State<ScreenMain> createState() => _ScreenMainState();
}

class _ScreenMainState extends State<ScreenMain> {
  int _selectedIndex = 0;

  

  static const List<Widget> _widgetOptions = <Widget>[
    ScreenHome(),
    ScreenCamera(),
    ScreenDiario(),
    ScreenAccount(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: Colors.transparent,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, size: 35),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.screenshot_outlined),
            selectedIcon: Icon(Icons.screenshot, size: 35),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book, size: 35),
            label: "",
          ),
          NavigationDestination(
            icon: Icon(Icons.account_box_outlined),
            selectedIcon: Icon(Icons.account_box, size: 35),
            label: '',
          ),
        ],
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
