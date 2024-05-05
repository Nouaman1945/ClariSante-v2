import 'package:flutter/material.dart';
import 'package:projectt/screens/Langue.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';

class Onboarding extends StatefulWidget {
  @override
  _OnboardingState createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  void _requestPermissions() async {
    // You can request multiple permissions at once.
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.location,
      Permission.notification,
    ].request();

    final info = statuses[Permission.location].toString();
    print(info);
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 50, left: 16),
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [Colors.indigo, Colors.lightBlue],
                  tileMode: TileMode.mirror,
                ).createShader(bounds),
                child: Text(
                  'ClariSante',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ),
          ),
          Center(
              child: Image.asset('images/logoo.png', height: 262, width: 262)),
          SizedBox(height: screenHeight * 0.1), // 2% of screen height
          Expanded(
            flex: 2,
            child: Container(// 30% of screen height
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24))),
              child: Column(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: screenHeight * 0.02), // 2% of screen height
                        Text('ClariSante: Votre\n compagnon de traitement\n Scannez, écoutez, responsabilisez.', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                        SizedBox(height: screenHeight * 0.01), // 1% of screen height
                        Text('Transformez votre expérience\n en matière de médicaments. Analysez, écoutez et renforcez\n votre parcours de santé sans effort. Votre\n assistant personnel pour les détails\n sur les médicaments, les rappels et bien plus encore.', style: TextStyle(fontSize: 14, color: Color(0xFF878787), fontWeight: FontWeight.w500), textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                  Spacer(), // Pushes the button to the bottom
                  SizedBox(
                    height: 53,
                    width: 376,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Langue())),
                      child: Text('Commencer', style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02), // 2% of screen height
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}