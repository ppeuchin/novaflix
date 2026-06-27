import 'package:flutter/material.dart';
import 'package:novaflix/screens/home.dart';
import 'package:novaflix/screens/profile.dart';
import 'package:novaflix/screens/settings.dart';

class Start extends StatefulWidget {
  const Start({super.key});

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {

  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Home(),
    Settings(),
    Profile()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('appbar'),
      // ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        indicatorColor: Colors.white,
        backgroundColor: Colors.black,
        elevation: 2,
        height: 70,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        selectedIndex: _selectedIndex,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home', selectedIcon: Icon(Icons.home),),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings', selectedIcon: Icon(Icons.settings),),
          NavigationDestination(icon: Icon(Icons.person_2_outlined), label: 'Profile', selectedIcon: Icon(Icons.person),),
        ]
      ),
    );
  }
}