import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, String>? medicamentInfo; // Les détails du médicament

  ResultScreen({this.medicamentInfo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails du médicament'),
          backgroundColor: Color(0xFFFC7B32)
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: medicamentInfo != null
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 5, // Ajoute une ombre
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nom du médicament : ${medicamentInfo?["MedNom"] ?? "Non disponible"}', // Afficher le nom ou un message par défaut
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Description : ${medicamentInfo?["description"] ?? "Non disponible"}',
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Dosage : ${medicamentInfo?["dosage"] ?? "Non disponible"}',
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
            : Center(
          child: Text('Aucun médicament trouvé.'),
        ),
      ),
    );
  }
}
