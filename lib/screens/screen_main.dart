import 'dart:math';

import 'package:flutter/material.dart';

class ScreenMain extends StatefulWidget {
  const ScreenMain({super.key});

  @override
  State<ScreenMain> createState() => _ScreenMainState();
}

class _ScreenMainState extends State<ScreenMain> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const Center(
      child: Text(
        'Pantalla de Inicio',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    ),
    Center(

      child: SafeArea(
        minimum: const EdgeInsets.only(top: 80),
        child: SizedBox(
         child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
      
                    },
                    child: Container(
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  const Text("Analisis de alimento"),
                  GestureDetector(
                    onTap: (){
              
                    },
                    child: Container(
                      child: Icon(Icons.settings),
                    ),
                  ),
                ],
              ),
                        ),
            )],
         ),
      ))
    ),
    const Center(
      child: Text(
        'Pantalla de Mensajes',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          
        ),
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
