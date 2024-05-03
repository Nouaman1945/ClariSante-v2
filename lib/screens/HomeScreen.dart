import 'package:flutter/material.dart';
import './ScannerScreen.dart';
import 'Pills_Reminder/PillsReminderScreen.dart'; // Updated import path
import './DoctorsScreen.dart';
import './PharmaciesScreen.dart';
import './SettingScreen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final Map<Widget, Map<String, dynamic>> _screens = {
    TextScanner(): {'icon': Icons.camera, 'label': 'Scanner'},
    PillsReminderScreen(): {'icon': Icons.alarm, 'label': 'Pills Alert'},
    DoctorsScreen(): {'icon': Icons.person, 'label': 'Doctors'},
    PharmaciesScreen(): {'icon': Icons.local_pharmacy, 'label': 'Pharmacies'},
    SettingsScreen(): {'icon': Icons.settings, 'label': 'Settings'},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens.keys.elementAt(_currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.cyan[600], // Couleur de l'icône sélectionnée

        items: _screens.entries.map((entry) {
          return BottomNavigationBarItem(
            icon: Icon(entry.value['icon']),
            label: entry.value['label'],
          );
        }).toList(),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}