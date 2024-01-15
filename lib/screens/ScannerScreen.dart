import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import '../utils/app_state.dart';

class ScannerScreen extends StatefulWidget {
  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  PickedFile? _pickedImage;

  Color getBackgroundColor(AppState appState) => appState.themeData == ThemeData.dark() ? Colors.white : Colors.black26;
  Color getButtonColor(AppState appState) => appState.themeData == ThemeData.dark() ? Colors.deepOrange : Colors.amber[100] ?? Colors.grey;
  Color getIconColor(AppState appState) => appState.themeData == ThemeData.dark() ? Colors.amber[100] ?? Colors.grey : Colors.deepOrange;

  FloatingActionButton createButton({required IconData icon, required Color iconColor, required Color buttonColor, required VoidCallback onPressed}) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: Icon(icon, color: iconColor),
      backgroundColor: buttonColor,
    );
  }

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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Colors.blue, Colors.red],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: _pickedImage != null
                  ? Image.file(File(_pickedImage!.path), fit: BoxFit.cover, width: double.infinity, height: double.infinity)
                  : createButton(icon: Icons.camera_alt, iconColor: iconColor, buttonColor: buttonColor, onPressed: () => _pickImage(ImageSource.camera)),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _pickedImage != null
                    ? createButton(icon: Icons.close, iconColor: Colors.white, buttonColor: Colors.red, onPressed: _deleteImage)
                    : Container(),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _pickedImage == null
                    ? createButton(icon: Icons.photo, iconColor: iconColor, buttonColor: buttonColor, onPressed: () => _pickImage(ImageSource.gallery))
                    : Container(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await ImagePicker().getImage(source: source);
    setState(() => _pickedImage = pickedImage);
  }

  void _deleteImage() => setState(() => _pickedImage = null);
}