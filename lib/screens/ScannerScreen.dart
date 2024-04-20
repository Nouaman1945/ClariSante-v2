import 'package:flutter/material.dart';
import 'package:gallery_picker/gallery_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../utils/app_state.dart';
import 'package:provider/provider.dart';

class ScannerScreen extends StatefulWidget {
  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  PickedFile? _pickedImage;
  String _extractedText = '';
  File? _selectedMedia; // Déclaration de la variable pour conserver l'image sélectionnée

  Color getBackgroundColor(AppState appState) =>
      appState.themeData == ThemeData.dark() ? Colors.white : Colors.black26;
  Color getButtonColor(AppState appState) =>
      appState.themeData == ThemeData.dark() ? Colors.deepOrange : Colors.amber[100] ?? Colors.grey;
  Color getIconColor(AppState appState) =>
      appState.themeData == ThemeData.dark() ? Colors.amber[100] ?? Colors.grey : Colors.deepOrange;

  @override
  Widget build(BuildContext context) {
    var appState = Provider.of<AppState>(context);
    Color backgroundColor = getBackgroundColor(appState);
    Color buttonColor = getButtonColor(appState);
    Color iconColor = getIconColor(appState);

    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner', style: TextStyle(fontFamily: 'Roboto', fontSize: 24, color: Colors.white)),
        backgroundColor: Colors.deepOrange,
      ),
      body: _buildUI(),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          List<MediaFile>? media = await GalleryPicker.pickMedia(context: context, singleMedia: true);

          if (media != null && media.isNotEmpty) {
            var data = await media.first.getFile();
            setState(() {
              _selectedMedia = data; // Conserver la référence de l'image sélectionnée
            });
          }
        },
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }

  Widget _buildUI() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (_selectedMedia == null)
          const Center(
            child: Text("Pick an image for text recognition"),
          )
        else
          Center(
            child: Image.file(
              _selectedMedia!,
              width: 200,
            ),
          ),
        _extractTextView(),
      ],
    );
  }

  Widget _extractTextView() {
    if (_selectedMedia == null) {
      return const Center(
        child: Text("No result"),
      );
    }

    return FutureBuilder<String?>(
      future: _extractText(_selectedMedia!), // Utiliser _selectedMedia ici
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return const Center(child: Text("Error extracting text"));
        } else {
          return Center(
            child: Text(
              snapshot.data ?? "",
              style: const TextStyle(
                fontSize: 25,
              ),
            ),
          );
        }
      },
    );
  }

  Future<String?> _extractText(File file) async {
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
    final InputImage inputImage = InputImage.fromFile(file);
    final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
    String text = recognizedText.text;
    textRecognizer.close();
    return text;
  }
}
