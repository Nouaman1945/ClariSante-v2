import 'package:flutter/material.dart';
import '../models/models.dart';

class PharmaciesScreen extends StatefulWidget {
  @override
  _PharmaciesScreenState createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends State<PharmaciesScreen> {
  // Ajoutez la logique de recherche de pharmacies ici

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pharmacies Near Me'),
      ),
      body: ListView.builder(
        itemCount: pharmacies.length,
        itemBuilder: (context, index) {
          var pharmacy = pharmacies[index];
          return ListTile(
            title: Text(pharmacy.name),
            subtitle: Text(pharmacy.address),
          );
        },
      ),
    );
  }
}
