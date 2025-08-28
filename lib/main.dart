import 'package:flutter/material.dart';
import 'module2_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'BottomNavigation + TabBar', home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    Center(child: Text('Módulo 1')),
    Module2Screen(),
    Center(child: Text('Módulo 3')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'M1'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'M2'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'M3'),
        ],
      ),
    );
  }
}
