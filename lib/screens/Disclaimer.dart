import 'package:flutter/material.dart';
import '/screens/HomeScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Disclaimer extends StatefulWidget {
  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimer> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    return Scaffold(
      body: Stack(
          children: [
      ListView(
      padding: EdgeInsets.all(8.0),
      children: [
        SizedBox(height: screenHeight * 0.05), // Add some space at the top
        Center(
            child: Text('CLAUSE DE NON-RESPONSABILITÉ',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red))),
        SizedBox(height: screenHeight * 0.02),
        Center(
            child: Text('Avertissement :',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Colors.red))),
        SizedBox(height: screenHeight * 0.02),
        Center(
            child: Text(
                'Les informations sur le médicament fournies dans le l application peut être exacte ou non, alors faites-le ne prendre aucun médicament sur la base de l information donnée. Doit consulter médecin avant de consommer un médicament.',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.red),
                textAlign: TextAlign.justify)),
        SizedBox(height: screenHeight * 0.03),
        Center(
            child: Text('AVIS DE NON-RESPONSABILITÉ',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold))),
        SizedBox(height: screenHeight * 0.02),
        SingleChildScrollView(
          child: Center(
              child: Text(
                  'Veuillez lire attentivement cet avis de non-responsabilité avant d utiliser l application de scanne de médicaments.'
                      ' L application de scanne de médicaments est conçue pour vous aider à identifier les médicaments en scannant leur code-barres ou en saisissant leur nom. '
                      'Elle ne doit pas être utilisée comme un substitut à l avis d un professionnel de la santé. '
                      'Les informations fournies par l application de scanne de médicaments sont à titre informatif uniquement et ne doivent pas être considérées comme des conseils médicaux.'
                      'Il est important de toujours consulter un professionnel de la santé avant de prendre un médicament, quel que soit le médicament.'
                      'L application de scanne de médicaments ne peut pas garantir l exactitude des informations qu elle fournit. '
                      'Les informations sur les médicaments peuvent changer au fil du temps et il est possible que l application ne soit pas à jour.',
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.justify)),
        ),
        SizedBox(height: screenHeight * 0.02),
      ],
    ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CheckboxListTile(
                    title: Text("J'ai lu toutes les informations et je suis d'accord", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.green)),
                    value: isChecked,
                    onChanged: (value) => setState(() => isChecked = value!),
                    activeColor: Colors.green,
                  ),
                  Padding(
                    padding: EdgeInsets.all(20.0),
                    child: ElevatedButton(
                      onPressed: isChecked ? _navigateToHomeScreen : null,
                      child: Text('Commencer', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    ),
                  ),
                ],
              ),
            ),
          ],
      ),
    );
  }

  void _navigateToHomeScreen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('disclaimerAccepted', true);
    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
  }
}