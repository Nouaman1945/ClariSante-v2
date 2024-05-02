import 'package:flutter/material.dart';

import 'Disclaimer.dart';
import 'DisclaimerEng.dart';
import 'Disclaimerarab.dart';

// Vos nouvelles pages pour chaque langue


class Langue extends StatelessWidget {
  const Langue({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo, Colors.cyan], // Couleur de dégradé
          ),
        ),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(left: 10, top: 40, right: 10),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  'Choose Language\nChoisir Votre Langue\nاختر اللغة',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 80),
              Column(
                children: [
                  LangChoices(langue: 'English'),
                  const SizedBox(height: 30),
                  LangChoices(langue: 'Français'),
                  const SizedBox(height: 30),
                  LangChoices(langue: 'عربي'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LangChoices extends StatelessWidget {
  final String langue;

  const LangChoices({Key? key, required this.langue}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 190,
      child: ElevatedButton(
        onPressed: () {
          switch (langue) {
            case 'English':
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Disclaimereng()), // Page en anglais
              );
              break;
            case 'Français':
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Disclaimer()), // Page en français
              );
              break;
            case 'عربي':
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Disclaimerarb()), // Page en arabe
              );
              break;
          }
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.indigo, Colors.blue],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              langue,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
