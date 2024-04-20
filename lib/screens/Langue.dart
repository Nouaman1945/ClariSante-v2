import 'package:flutter/material.dart';
import 'package:projectt/screens/Disclaimer.dart';


class Langue extends StatelessWidget {
  const Langue({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFC7B32),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.only(left: 10, top: 40, right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
          children: [
            Padding(
              padding: EdgeInsets.only(top: 20), // Add padding to the top of the text
              child: Text(
                'Choose Language\nChoisir Votre Langue\nاختر اللغة',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 80), // Add space between the title and LangChoices
            Container(
              child: Column(
                children: [
                  LangChoices(langue: 'English'),
                  SizedBox(height: 30), // Add space between LangChoices
                  LangChoices(langue: 'Français'),
                  SizedBox(height: 30), // Add space between LangChoices
                  LangChoices(langue: 'عربي'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LangChoices extends StatelessWidget {
  final String langue;

  const LangChoices({Key? key, required this.langue});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 190,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Disclaimer()));
        },
        child: Text(
          langue,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFFC7B32),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
