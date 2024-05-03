import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/Doctor.dart'; // Assurez-vous que le modèle Doctor est correctement importé

Future<void> _openInMaps(String address) async {
  final Uri mapUri = Uri.parse('https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}');
  if (await canLaunchUrl(mapUri)) {
    await launchUrl(mapUri);
  } else {
    print('Could not open the map with the address');
  }
}

class DoctorsScreen extends StatefulWidget {
  @override
  _DoctorsScreenState createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  String? userCity;
  final TextEditingController _cityController = TextEditingController();

  Future<List<Doctor>> _loadDoctors() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/doctores.json');
      final List<dynamic> jsonList = jsonDecode(jsonString);
      List<Doctor> doctors = jsonList.map((json) => Doctor.fromJson(json)).toList();

      if (userCity != null) {
        String normalizedUserCity = userCity!.trim().toLowerCase();
        return doctors.where((doctor) => doctor.city.trim().toLowerCase() == normalizedUserCity).toList();
      }

      return doctors;
    } catch (e) {
      print("Error loading doctors: $e");
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          userCity == null ? 'Enter Your City' : 'Doctors in ${userCity}',
          style: const TextStyle(fontFamily: 'Roboto', fontSize: 24, color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan], // Les couleurs du dégradé
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () {
            setState(() => userCity = null); // Réinitialisation de la ville
          },
        ),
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
                decoration: const InputDecoration(
                  labelText: 'Enter your city',
                  border: OutlineInputBorder(
                     // Coins arrondis
                    borderSide: BorderSide(
                      color: Colors.cyan, // Couleur de la bordure

                    ),

                ),
              ),
            ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent, // Pour permettre le dégradé
                shadowColor: Colors.transparent, // Pour éviter les ombres indésirables
              ),
              onPressed: () {
                setState(() => userCity = _cityController.text); // Définir la ville
              },
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo, Colors.cyan], // Un dégradé d'orange à rouge
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8), // Pour arrondir les coins
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24), // Ajuster le remplissage
                  child: const Text('Valider', style: TextStyle(color: Colors.white)), // Conserver le style du texte
                ),
              ),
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
              var specialties = doctors.map((doctor) => doctor.specialty).toSet().toList();

              return ListView.builder(
                itemCount: specialties.length,
                itemBuilder: (context, index) {
                  var specialty = specialties[index];
                  var doctorsInSpecialty = doctors.where((doctor) => doctor.specialty == specialty).toList();

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ExpansionTile(
                      title: Text('$specialty (${doctorsInSpecialty.length})',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      children: doctorsInSpecialty.map((doctor) {
                        return ListTile(
                          leading: const Icon(Icons.person),
                          title: Text('${doctor.name} ${doctor.fullName}', style: TextStyle(fontSize: 22)),
                          subtitle: Text('${doctor.specialty} - ${doctor.address}, ${doctor.city}'),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text('${doctor.name} ${doctor.fullName}'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('Address: ${doctor.address}'),
                                      Text('City: ${doctor.city}'),
                                      Text('Specialty: ${doctor.specialty}'),
                                      Row(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              _openInMaps(doctor.address); // Ouvrir Google Maps avec l'adresse
                                            },
                                            child: Text('Open in Maps'),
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
                    ),
                  );
                },
              );
            }
          }

          return Center(child: Text('No doctors found in ${userCity}'));
        },
      ),
    );
  }
}
