import 'package:flutter/material.dart';
import '../models/Doctor.dart';

class DoctorsScreen extends StatefulWidget {
  @override
  _DoctorsScreenState createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  List<Doctor> doctors = [
    Doctor(name: 'Doctor 1', specialty: 'Generalist', address: '123 Main St', phoneNumber: '1234567890'),
    Doctor(name: 'Doctor 2', specialty: 'Orthopedist', address: '456 Maple Ave', phoneNumber: '1234567890'),
    Doctor(name: 'Doctor 3', specialty: 'Dentist', address: '789 Oak Dr', phoneNumber: '1234567890'),
    // Add more doctors as needed
  ];

  Map<String, bool> expandedSpecialties = {};

  @override
  Widget build(BuildContext context) {
    var specialties = doctors.map((doctor) => doctor.specialty).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Doctors in My City', style: TextStyle(fontFamily: 'Roboto', fontSize: 24, color: Colors.black)),
        backgroundColor: Color(0xFFFC7B32), // Main color of the app
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text('Total doctors: ${doctors.length}', style: TextStyle(fontSize: 18)),
            ListView.builder(
              shrinkWrap: true,
              itemCount: specialties.length,
              itemBuilder: (context, index) {
                var specialty = specialties[index];
                var doctorsInSpecialty = doctors.where((doctor) => doctor.specialty == specialty).toList();

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4.0), // Add a vertical gap between each type
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(8.0), // Add a border radius
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text('$specialty (${doctorsInSpecialty.length})',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          trailing: Icon(Icons.arrow_drop_down),
                          onTap: () {
                            setState(() {
                              expandedSpecialties[specialty] = !(expandedSpecialties[specialty] ?? false);
                            });
                          },
                        ),
                        if (expandedSpecialties[specialty] ?? false)
                          ...doctorsInSpecialty.map((doctor) {
                            return ListTile(
                              title: Text(doctor.name, style: TextStyle(fontSize: 16)),
                              subtitle: Text(doctor.address, style: TextStyle(fontSize: 14)),
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      contentPadding: const EdgeInsets.all(16.0), // Adjust the padding
                                      title: Text(doctor.name, style: TextStyle(fontSize: 18)),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min, // Make the column smaller
                                        mainAxisAlignment: MainAxisAlignment.spaceAround, // Evenly distribute the space
                                        children: [
                                          Text('Address: ${doctor.address}', style: TextStyle(fontSize: 16)),
                                          Text('Phone number: ${doctor.phoneNumber}', style: TextStyle(fontSize: 16)),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceAround, // Evenly distribute the space
                                            children: [
                                              TextButton(
                                                onPressed: () {
                                                  // Add the logic to open Google Maps here
                                                },
                                                child: Text('Open in Maps', style: TextStyle(fontSize: 16)),
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  // Add the logic to open the phone dialer here
                                                },
                                                child: Text('Call', style: TextStyle(fontSize: 16)),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          }).toList(),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}