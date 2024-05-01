import 'package:flutter/material.dart';
import '../models/Pharmacy.dart';

class PharmaciesScreen extends StatelessWidget {
  final List<Pharmacy> pharmacies = [
    Pharmacy(name: 'Pharmacy 1', address: '123 Main St', distance: 1.2),
    Pharmacy(name: 'Pharmacy 2', address: '456 Maple Ave', distance: 2.5),
    Pharmacy(name: 'Pharmacy 3', address: '789 Oak Dr', distance: 3.7),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pharmacies Near Me'),
        backgroundColor: Color(0xFFFC7B32),
      ),
      body: ListView.builder(
        itemCount: pharmacies.length,
        itemBuilder: (context, index) {
          var pharmacy = pharmacies[index];
          return ListTile(
            title: Text(pharmacy.name),
            subtitle: Text('${pharmacy.address}\nDistance: ${pharmacy.distance} km'),
            trailing: ElevatedButton(
              onPressed: () {},
              child: Text('Open'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFC7B32),
              ),
            ),
          );
        },
      ),
    );
  }
}