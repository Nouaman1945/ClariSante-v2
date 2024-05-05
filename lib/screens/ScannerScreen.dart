import 'dart:io';
import 'dart:convert'; // Pour décoder le JSON
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart'; // Pour charger des ressources comme le fichier JSON
import 'ResultScreen.dart'; // Importer la classe pour afficher les résultats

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

  Future<void> requestCameraPermission() async {
    final status = await Permission.camera.request();
    setState(() => isPermissionGranted = (status == PermissionStatus.granted)); // Mettre à jour l'état de la permission
  }

  void _loadMedicaments() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/medicaments.json'); // Charger le fichier JSON
      final List<dynamic> jsonList = jsonDecode(jsonString); // Décoder le JSON

      medicaments = jsonList.map((item) {
        if (item is Map) {
          return item.map(
                (key, value) => MapEntry(key.toString(), value.toString()), // Conversion en chaînes
          );
        } else {
          throw Exception("L'élément n'est pas un Map de chaînes");
        }
      }).toList();
    } catch (e) {
      print("Erreur lors du chargement des médicaments: $e");
    }
  }

  Map<String, String>? _findMedicaments(String text) {
    for (var med in medicaments) {
      if (med.containsKey("MedNom") && text.toLowerCase().contains(med["MedNom"]!.toLowerCase())) {
        return {
          'MedNom': med["MedNom"] ?? 'Pas de nom',
          'description': med["Description"] ?? 'Pas de description',
          'dosage': med["Dosage"] ?? 'Pas de dosage',

          'MedNomArb': med["MedNomArb"] ?? 'Pas de nom',
          'DéscriptionArb': med["DéscriptionArb"] ?? 'ليس هناك وصف',
          'dosageArb': med["DosageArb"] ?? 'Pas de dosage'
        };
      }
    }
    return null; // Aucun médicament trouvé
  }

  Future<void> scanImage() async {
    if (cameraController == null || !cameraController!.value.isInitialized) {
      return; // Si le contrôleur n'est pas prêt
    }

    try {
      final pictureFile = await cameraController!.takePicture(); // Prendre une photo
      final filePath = pictureFile.path; // Obtenir le chemin du fichier
      final inputImage = InputImage.fromFile(File(filePath));
      final recognizerText = await textRecogniser.processImage(inputImage); // Reconnaître le texte

      final foundMedicament = _findMedicaments(recognizerText.text); // Chercher des médicaments

      if (foundMedicament != null) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              medicamentInfo: foundMedicament, // Détails du médicament
              imagePath: filePath, // Chemin de la photo scannée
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
        SnackBar(content: Text('Erreur lors du scan du texte')),
      );
    }
  }

  Future<void> chooseImageFromGallery() async {
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) {
      return; // Si aucune image n'est choisie
    }

    final file = File(pickedFile.path);
    final inputImage = InputImage.fromFile(file);
    final recognizerText = await textRecogniser.processImage(inputImage);

    final foundMedicament = _findMedicaments(recognizerText.text);

    if (foundMedicament != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            medicamentInfo: foundMedicament,
            imagePath: file.path,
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
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    stopCamera(); // Arrêter la caméra
    textRecogniser.close();
    super.dispose();
  }

  void stopCamera() {
    if (cameraController != null && cameraController!.value.isInitialized) {
      cameraController!.dispose();
      cameraController = null;
    }
  }

  void initCameraController(List<CameraDescription> cameras) {
    if (cameraController != null) {
      return; // Si le contrôleur est déjà initialisé
    }

    CameraDescription? camera;
    for (var i = 0; i < cameras.length; i++) {
      final CameraDescription current = cameras[i];
      if (current.lensDirection == CameraLensDirection.back) {
        camera = current;
        break; // Choisir la caméra arrière
      }
    }

    if (camera != null) {
      cameraSelected(camera); // Initialiser le contrôleur
    }
  }

  Future<void> cameraSelected(CameraDescription camera) async {
    cameraController = CameraController(camera, ResolutionPreset.max, enableAudio: false);
    await cameraController?.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text('Scanner',style: TextStyle(color: Colors.white),),
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.cyan],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          body: isPermissionGranted
              ? Column(
            children: [
              Expanded(
                child: FutureBuilder<List<CameraDescription>>(
                  future: availableCameras(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      initCameraController(snapshot.data!);
                      return Padding(
                        padding: EdgeInsets.only(top: constraints.maxHeight * 0.02), // Use a percentage of the screen height
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CameraPreview(cameraController!),
                          ),
                        ),
                      );
                    } else {
                      return const LinearProgressIndicator();
                    }
                  },
                ),
              ),
              ElevatedButton(
                onPressed: scanImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: constraints.maxHeight * 0.01, horizontal: constraints.maxWidth * 0.05), // Use a percentage of the screen width and height
                  child: Text(
                    'Scanner',
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: chooseImageFromGallery,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: constraints.maxHeight * 0.01, horizontal: constraints.maxWidth * 0.05), // Use a percentage of the screen width and height
                  child: Text(
                    'Scanner depuis la galerie',
                  ),
                ),
              ),
            ],
          )
              : Center(
            child: Text(
              'Permission de caméra refusée. Accordez la permission pour utiliser la caméra.',
            ),
          ),
        );
      },
    );
  }
}