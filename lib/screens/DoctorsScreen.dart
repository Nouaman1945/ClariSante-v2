import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/Doctor.dart';

class DoctorsScreen extends StatefulWidget {
  @override
  _DoctorsScreenState createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  String? userCity;
  final TextEditingController _cityController = TextEditingController();

  Future<List<Doctor>> _loadDoctors() async {
    final String jsonString = await rootBundle.loadString('assets/doctores.json');
    final List<dynamic> jsonList = jsonDecode(jsonString);
    List<Doctor> doctors = jsonList.map((json) => Doctor.fromJson(json)).toList();
    return doctors.where((doctor) => doctor.city.trim().toLowerCase() == userCity?.trim().toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          userCity == null ? 'Enter Your City' : 'Doctors in ${userCity}',
          style: TextStyle(fontFamily: 'Roboto', fontSize: 24, color: Colors.black),
        ),
        backgroundColor: Color(0xFFFC7B32),
      ),
      body: userCity == null
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _cityController,
                decoration: InputDecoration(
                  labelText: 'Enter your city',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFC7B32),
              ),
              onPressed: () {
                setState(() => userCity = _cityController.text);
              },
              child: Text('Valider',style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      )
          : FutureBuilder<List<Doctor>>(
        future: _loadDoctors(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('An error occurred while loading doctors'));
          } else if (snapshot.hasData) {
            var doctors = snapshot.data!;
            if (doctors.isNotEmpty) {
              return ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  var doctor = doctors[index];
                  return ListTile(
                    title: Text('${doctor.name} ${doctor.fullName}',
                        style: TextStyle(fontSize: 22)),
                    subtitle: Text('${doctor.specialty} - ${doctor.address}, ${doctor.city}'),
                    onTap: () => launch('https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(doctor.address)}'),
                  );
                },
              );
            }
            return Center(child: Text('No doctors found in ${userCity}'));
          }
          return Center(child: Text('No data available'));
        },
      ),
    );
  }
}