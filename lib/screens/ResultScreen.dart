import 'dart:ui';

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
      await flutterTts.setVolume(1.0); // Volume maximum
      await flutterTts.setSpeechRate(0.5); // Vitesse normale
      await flutterTts.setPitch(1.0); // Pitch normal
    } catch (e) {
      print("Erreur lors de l'initialisation du TTS : $e"); // Gérer les erreurs
    }
  }

  Future<void> readDetailsInFrench() async {
    await flutterTts.setLanguage('fr-FR'); // Configurer la langue française
    final description = widget.medicamentInfo?["description"] ?? "Pas de description";
    final dosage = widget.medicamentInfo?["dosage"] ?? "Pas de dosage";

    final frenchText = "Description : $description. Dosage : $dosage.";

    try {
      await flutterTts.speak(frenchText); // Lire le texte en français
    } catch (e) {
      print("Erreur lors de la synthèse vocale en français : $e");
    }
  }

  Future<void> readDetailsInArabic() async {
    await flutterTts.setLanguage('ar'); // Configurer la langue arabe
    final medName = widget.medicamentInfo?["MedNomArb"] ?? "غير معروف";
    final description = widget.medicamentInfo?["DéscriptionArb"] ?? "ليس هناك وصف";
    final dosage = widget.medicamentInfo?["dosageArb"] ?? "لا يوجد جرعة";

    final arabicText = "اسم الدواء: $medName. الوصف: $description. الجرعة: $dosage.";

    try {
      await flutterTts.speak(arabicText); // Lire le texte en arabe
    } catch (e) {
      print("Erreur lors de la synthèse vocale en arabe : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final medicamentInfo = widget.medicamentInfo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat', style: TextStyle(color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan], // Les couleurs du dégradé
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // Change la couleur de la flèche de retour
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
              const SizedBox(height: 20),
            ],
            if (medicamentInfo != null) ...[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                              fontSize : 16,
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
                    IconButton(
                      icon: const Icon(Icons.volume_up),
                      color: Colors.indigo,
                      onPressed: () async {
                        await readDetailsInFrench(); // Lire les détails en français
                      },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'اسم الدواء : ${medicamentInfo?["MedNomArb"]}',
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
                            text: 'الوصف : ',
                            style: TextStyle(
                              fontWeight:FontWeight.bold,
                              fontSize : 16,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: medicamentInfo?["DéscriptionArb"] ?? '',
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
                            text: 'الجرعة : ',
                            style: TextStyle(
                              fontWeight:FontWeight.bold,
                              fontSize : 16,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: medicamentInfo?["dosageArb"] ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.volume_up),
                      color: Colors.indigo,
                      onPressed: () async {
                        await readDetailsInArabic(); // Lire les détails en arabe
                      },
                    ),
                  ],
                ),

              ),


            ],
            if (medicamentInfo == null) ...[
              const Text(
                'Aucun médicament trouvé.',
                style: const TextStyle(fontSize: 16, color: Colors.red,),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
