import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // Pour la synthèse vocale
import 'dart:io'; // Pour utiliser File

class ResultScreen extends StatefulWidget {
  final Map<String, String>? medicamentInfo;
  final String? imagePath;

  const ResultScreen({
    Key? key,
    this.medicamentInfo,
    this.imagePath,
  }) : super(key: key);

  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final FlutterTts flutterTts = FlutterTts(); // Instance de synthèse vocale

  @override
  void initState() {
    super.initState();
    _initializeTts(); // Initialiser le TTS
  }

  void _initializeTts() async {
    try {
      await flutterTts.setLanguage('fr-FR'); // Configurer la langue
      await flutterTts.setVolume(1.0); // Volume maximum
      await flutterTts.setSpeechRate(0.5); // Vitesse normale
      await flutterTts.setPitch(1.0); // Pitch normal
    } catch (e) {
      print("Erreur lors de l'initialisation du TTS : $e"); // Gérer les erreurs
    }
  }

  @override
  Widget build(BuildContext context) {
    final medicamentInfo = widget.medicamentInfo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Result',style:TextStyle(color: Colors.white)),
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                colors: [Colors.indigo, Colors.cyan], // Les couleurs du dégradé
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                ),
    ),
          ),
        iconTheme: IconThemeData(
          color: Colors.white, // Change la couleur de la flèche de retour à blanc
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (widget.imagePath != null) ...[
              Center(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  elevation: 5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: SizedBox(
                      height: 200,
                      width: 400,
                      child: Image.file(
                        File(widget.imagePath!),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Espacement
            ],
            if (medicamentInfo != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Nom : ${medicamentInfo?["MedNom"]}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: 'Description : ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: medicamentInfo?["description"] ?? '',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: 'Dosage : ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: medicamentInfo?["dosage"] ?? '',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.volume_up),
                    color: Colors.indigo, // Change la couleur de l'icône vocale
                    onPressed: () async {
                      final description = medicamentInfo?["description"];
                      final dosage = medicamentInfo?["dosage"];
                      try {
                        await flutterTts.speak("Description: $description. Dosage: $dosage.");
                      } catch (e) {
                        print("Erreur lors de la synthèse vocale : $e"); // Gérer les erreurs
                      }
                    },
                  ),
                ],
              ),
            ],
            if (medicamentInfo == null) ...[
              const Text(
                'Aucun médicament trouvé.',
                style: const TextStyle(fontSize: 16, color: Colors.cyanAccent),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
