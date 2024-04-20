import 'package:flutter/material.dart';
import '../models/Pharmacy.dart';

class PharmaciesScreen extends StatefulWidget {
  @override
  _PharmaciesScreenState createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends State<PharmaciesScreen> {
  List<Pharmacy> pharmacies = [
    Pharmacy(name: 'Pharmacy 1', address: '123 Main St', distance: 1.2),
    Pharmacy(name: 'Pharmacy 2', address: '456 Maple Ave', distance: 2.5),
    Pharmacy(name: 'Pharmacy 3', address: '789 Oak Dr', distance: 3.7),
    // Add more pharmacies as needed
  ];

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    Color backgroundColor = isDarkMode ? Colors.grey[850]! : Colors.white;
    Color textColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pharmacies Near Me', style: TextStyle(color: textColor)),
        backgroundColor: Color(0xFFFC7B32), // Main color of the app
      ),
      body: Container(
        color: backgroundColor, // Use a solid color for the background
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Add the logic to filter pharmacies by 'Near Me' here
                    },
                    child: Text('Near Me', style: TextStyle(color: textColor)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFC7B32), // Main color of the app
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Add the logic to filter pharmacies by '24/7' here
                    },
                    child: Text('24/7', style: TextStyle(color: textColor)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFC7B32), // Main color of the app
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: pharmacies.length,
                itemBuilder: (context, index) {
                  var pharmacy = pharmacies[index];
                  return Card(
                    color: backgroundColor,
                    child: ListTile(
                      title: Text(pharmacy.name, style: TextStyle(color: textColor)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(pharmacy.address, style: TextStyle(color: textColor)),
                          Text('Distance: ${pharmacy.distance} km', style: TextStyle(color: textColor)), // Assuming the distance is in kilometers
                        ],
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          // Add the logic to open Google Maps here
                        },
                        child: Text('Open', style: TextStyle(color: textColor)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFC7B32), // Main color of the app
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}