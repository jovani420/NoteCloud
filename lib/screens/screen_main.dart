import 'dart:io';

import 'package:flutter/material.dart';
import 'package:login/screens/Screen_account.dart';
import 'package:login/screens/Screen_camera.dart';
import 'package:login/screens/Screen_home.dart';
import 'package:login/services/camera_service.dart';

class ScreenMain extends StatefulWidget {
  const ScreenMain({super.key});

  @override
  State<ScreenMain> createState() => _ScreenMainState();
}

class _ScreenMainState extends State<ScreenMain> {
  int _selectedIndex = 1;



  final List<Widget> _widgetOptions = <Widget>[
    const ScreenHome(),
    const ScreenCamera(),
    const ScreenAccount()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40.0),
            topRight: Radius.circular(40.0),
          ),
          child: NavigationBar(
            backgroundColor: Colors.white,
            indicatorColor: Colors.transparent,
            indicatorShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            destinations: const <Widget>[
              NavigationDestination(
                tooltip: "dsd",
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: '',
              ),
              NavigationDestination(
                icon: Icon(Icons.screenshot_outlined),
                selectedIcon: Icon(Icons.screenshot, size: 35),
                label: '',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_box_outlined),
                selectedIcon: Icon(Icons.account_box),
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
        ),
      ),
    );
  }
}
