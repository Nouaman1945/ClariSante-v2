import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import '../utils/app_state.dart'; // Import the AppState class

class ScannerScreen extends StatefulWidget {
  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  PickedFile? _pickedImage;

  @override
  Widget build(BuildContext context) {
    var appState = Provider.of<AppState>(context);

    // Define background and button colors based on the theme
    Color backgroundColor = appState.themeData == ThemeData.dark()
        ? Colors.white
        : Colors.black26;  // Light background color for light theme

    Color buttonColor = appState.themeData == ThemeData.dark()
        ? Colors.deepOrange
        : Colors.amber[100] ?? Colors.grey;

    Color iconColor = appState.themeData == ThemeData.dark()
        ? Colors.amber[100] ?? Colors.grey// Dark icon color for dark theme
        : Colors.deepOrange; // Light icon color for light theme

    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner'),
      ),
      body: Container(
        color: backgroundColor,
        child: Stack(
          children: [
            Center(
              child: _pickedImage != null
                  ? Image.file(
                File(_pickedImage!.path),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              )
                  : ElevatedButton(
                onPressed: () {
                  _pickImage(ImageSource.camera);
                },
                child: Icon(
                  Icons.camera_alt,
                  color: iconColor,
                ),
                style: ElevatedButton.styleFrom(
                  shape: CircleBorder(),
                  primary: buttonColor,
                  padding: EdgeInsets.all(40),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _pickedImage != null
                    ? ElevatedButton(
                  onPressed: () {
                    _deleteImage();
                  },
                  child: Icon(
                    Icons.close,
                    color: Colors.white, // Customize as needed
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    primary: Colors.red,
                    padding: EdgeInsets.all(8),
                  ),
                )
                    : Container(),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _pickedImage == null
                    ? ElevatedButton(
                  onPressed: () {
                    _pickImage(ImageSource.gallery);
                  },
                  child: Icon(
                    Icons.photo,
                    color: iconColor,
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    primary: buttonColor,
                    padding: EdgeInsets.all(16),
                  ),
                )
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

    setState(() {
      _pickedImage = pickedImage;
    });
  }

  void _deleteImage() {
    setState(() {
      _pickedImage = null;
    });
  }
}
