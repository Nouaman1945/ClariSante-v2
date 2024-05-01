import 'dart:io';
import 'dart:convert'; // Pour décoder le JSON
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart'; // Pour charger des ressources comme le fichier JSON

import 'ResultScreen.dart'; // Importer la classe pour afficher les résultats
const appPrimaryColor = Color(0xFFFC7B32);


class TextScanner extends StatefulWidget {
  const TextScanner({Key? key}) : super(key: key);

  @override
  _TextScannerState createState() => _TextScannerState();
}

class _TextScannerState extends State<TextScanner> with WidgetsBindingObserver {
  late final Future<void> future;
  CameraController? cameraController;
  final textRecogniser = TextRecognizer(); // Pour la reconnaissance de texte
  final ImagePicker imagePicker = ImagePicker(); // Pour choisir des images
  bool isPermissionGranted = false;
  List<Map<String, String>> medicaments = []; // Pour stocker les médicaments depuis le JSON

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    future = requestCameraPermission(); // Demander la permission pour la caméra
    _loadMedicaments(); // Charger le fichier JSON des médicaments
  }

  void _loadMedicaments() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/medicaments.json'); // Charger le fichier
      final List<dynamic> jsonList = jsonDecode(jsonString); // Décoder le JSON

      // Assurez-vous que chaque élément est une carte de chaînes
      medicaments = jsonList.map((item) {
        if (item is Map) {
          return item.map(
                (key, value) => MapEntry(key.toString(), value.toString()), // Conversion explicite en chaînes
          );
        } else {
          throw Exception("L'élément n'est pas une carte de chaînes");
        }
      }).toList();
    } catch (e) {
      print("Erreur lors du chargement des médicaments: $e");
    }
  }

  // Fonction pour rechercher un médicament dans le texte
  Map<String, String>? _findMedicaments(String text) {
    for (var med in medicaments) {
      if (med.containsKey("MedNom") && text.toLowerCase().contains(med["MedNom"]!.toLowerCase())) {
        return {
          'MedNom': med["MedNom"] ?? 'Pas de nom',
          'description': med["Description"] ?? 'Pas de description',
          'dosage': med["Dosage"] ?? 'Pas de dosage'
        };
      }
    }
    return null; // Aucun médicament trouvé
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    stopCamera(); // Disposer du contrôleur de la caméra
    textRecogniser.close(); // Fermer le TextRecognizer
    super.dispose(); // Appeler le dispose de la classe parente
  }

  Future<void> requestCameraPermission() async {
    final status = await Permission.camera.request(); // Demander la permission
    setState(() {
      isPermissionGranted = (status == PermissionStatus.granted); // Mettre à jour l'état de la permission
    });
  }

  void startCamera() {
    if (cameraController == null || !cameraController!.value.isInitialized) { // Vérifier l'initialisation
      return;
    }

    cameraSelected(cameraController!.description); // Re-initialiser si nécessaire
  }

  void stopCamera() {
    if (cameraController != null && cameraController!.value.isInitialized) { // Disposer si le contrôleur est initialisé
      cameraController!.dispose(); // Disposer du contrôleur
      cameraController = null; // Mettre à null après disposition
    }
  }

  void initCameraController(List<CameraDescription> cameras) {
    if (cameraController != null) { // Si le contrôleur est déjà initialisé, ne faites rien
      return;
    }

    CameraDescription? camera;
    for (var i = 0; i < cameras.length; i++) {
      final CameraDescription current = cameras[i];
      if (current.lensDirection == CameraLensDirection.back) { // Choisir la caméra arrière
        camera = current;
        break;
      }
    }

    if (camera != null) {
      cameraSelected(camera); // Initialiser avec la caméra arrière
    }
  }

  Future<void> cameraSelected(CameraDescription camera) async {
    cameraController = CameraController(camera, ResolutionPreset.max, enableAudio: false);
    await cameraController?.initialize(); // Initialiser le contrôleur
    if (mounted) {
      setState(() {}); // Mettre à jour l'état si le contrôleur est prêt
    }
  }

  // Scanner une image à partir de la caméra
  Future<void> scanImage() async {
    if (cameraController == null || !cameraController!.value.isInitialized) { // Vérifier le contrôleur
      return; // Ne rien faire si le contrôleur n'est pas prêt
    }

    try {
      final pictureFile = await cameraController!.takePicture(); // Prendre une photo
      final file = File(pictureFile.path); // Créer un fichier
      final inputImage = InputImage.fromFile(file); // Créer un InputImage
      final recognizerText = await textRecogniser.processImage(inputImage); // Reconnaître le texte

      final foundMedicament = _findMedicaments(recognizerText.text); // Chercher des médicaments

      if (foundMedicament != null) { // Si des détails de médicament sont trouvés
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              medicamentInfo: foundMedicament, // Transmettez uniquement les détails des médicaments
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Aucun médicament trouvé dans le texte scanné')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Une erreur est survenue lors du scan du texte')),
      );
    }
  }


  // Scanner du texte depuis la galerie
  Future<void> chooseImageFromGallery() async {
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) {
      return;
    }

    final file = File(pickedFile.path); // Créer un fichier
    final inputImage = InputImage.fromFile(file); // Créer un InputImage
    final recognizerText = await textRecogniser.processImage(inputImage); // Reconnaître le texte

    final foundMedicament = _findMedicaments(recognizerText.text); // Chercher des médicaments

    if (foundMedicament != null) { // Si des médicaments sont trouvés
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            medicamentInfo: foundMedicament, // Passez uniquement `medicamentInfo`
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Aucun médicament trouvé.')),
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (cameraController == null || !cameraController!.value.isInitialized) { // Vérifier le contrôleur
      return;
    }

    if (state == AppLifecycleState.inactive) { // Si l'application est inactive
      stopCamera(); // Arrêter la caméra
    } else if (state == AppLifecycleState.resumed) { // Si l'application reprend
      startCamera(); // Redémarrer la caméra
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner'),
        backgroundColor: appPrimaryColor, // Couleur de l'interface utilisateur
      ),
      body: isPermissionGranted
          ? Column(
        children: [
          Expanded(
            child: FutureBuilder<List<CameraDescription>>(
              future: availableCameras(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  initCameraController(snapshot.data!); // Initialiser le contrôleur
                  return Center(
                    child: CameraPreview(cameraController!), // Prévisualisation de la caméra
                  );
                } else {
                  return const LinearProgressIndicator(); // Indicateur de chargement
                }
              },
            ),
          ),
          ElevatedButton(
            onPressed: scanImage, // Action pour scanner avec la caméra
            child: Text('Scanner avec la caméra'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
                backgroundColor: appPrimaryColor, // Couleur du texte
            ),
          ),
          ElevatedButton(
            onPressed: chooseImageFromGallery, // Action pour scanner depuis la galerie
            child: Text('Scanner depuis la galerie'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
                backgroundColor: appPrimaryColor, // Couleur du texte
            ),
          ),
        ],
      )
          : Center(
        child: Text(
            'Permission caméra refusée. Accordez la permission pour utiliser l appareil photo.',
        ),
      ),
    );
  }
}
