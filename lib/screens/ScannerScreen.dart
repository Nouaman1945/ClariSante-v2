import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'ResultScreen.dart';

class TextScanner extends StatefulWidget {
  const TextScanner({Key? key}) : super(key: key);

  @override
  State<TextScanner> createState() => _TextScannerState();
}

class _TextScannerState extends State<TextScanner> with WidgetsBindingObserver {
  late final Future<void> future;
  CameraController? cameraController;
  final textRecogniser = TextRecognizer();
  final ImagePicker imagePicker = ImagePicker();
  bool isPermissionGranted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    future = requestCameraPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    stopCamera();
    textRecogniser.close();
    super.dispose();
  }

  Future<void> requestCameraPermission() async {
    final status = await Permission.camera.request();
    setState(() {
      isPermissionGranted = (status == PermissionStatus.granted);
    });
  }

  Future<void> chooseImageFromGallery() async {
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) {
      return;
    }

    final file = File(pickedFile.path);
    final inputImage = InputImage.fromFile(file);
    final recognizerText = await textRecogniser.processImage(inputImage);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ResultScreen(text: recognizerText.text),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (cameraController == null || !cameraController!.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      stopCamera();
    } else if (state == AppLifecycleState.resumed) {
      startCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scanner'),
        backgroundColor: Color(0xFFFC7B32),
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
                  return Center(
                    child: CameraPreview(cameraController!),
                  );
                } else {
                  return const LinearProgressIndicator();
                }
              },
            ),
          ),
          ElevatedButton(
            onPressed: scanImage,
            child: Text('Scanner'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white, backgroundColor: Color(0xFFFC7B32),    // Couleur du texte
            ),
          ),

          ElevatedButton(
            onPressed: chooseImageFromGallery,
            child: Text('Scan Text from Gallery'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white, backgroundColor: Color(0xFFFC7B32),    // Couleur du texte
            ),
          ),

        ],
      )
          : Center(
        child: Text(
          'Camera Permission Denied. Please grant camera permission in settings.',
        ),
      ),
    );
  }

  void initCameraController(List<CameraDescription> cameras) {
    if (cameraController != null) {
      return;
    }

    CameraDescription? camera;
    for (var i = 0; i < cameras.length; i++) {
      final CameraDescription current = cameras[i];
      if (current.lensDirection == CameraLensDirection.back) {
        camera = current;
        break;
      }
    }

    if (camera != null) {
      cameraSelected(camera);
    }
  }

  Future<void> cameraSelected(CameraDescription camera) async {
    cameraController =
        CameraController(camera, ResolutionPreset.max, enableAudio: false);
    await cameraController?.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  void startCamera() {
    if (cameraController != null) {
      cameraSelected(cameraController!.description);
    }
  }

  void stopCamera() {
    cameraController?.dispose();
  }

  Future<void> scanImage() async {
    if (cameraController == null) {
      return;
    }

    try {
      final pictureFile = await cameraController!.takePicture();
      final file = File(pictureFile.path);
      final inputImage = InputImage.fromFile(file);
      final recognizerText = await textRecogniser.processImage(inputImage);

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ResultScreen(text: recognizerText.text),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred when scanning text')),
      );
    }
  }
}