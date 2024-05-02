import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '/screens/HomeScreen.dart';

class Disclaimer extends StatefulWidget {
  const Disclaimer({super.key});

  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimer> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 60, bottom: 20),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.warning_amber, color: Colors.red),
                SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'CLAUSE DE NON-RESPONSABILITÉ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),

                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.warning_amber, color: Colors.red),
              ],
            ),
            SizedBox(
              height: 18,
            ),
            Text(
              'Avertissement :',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Les informations sur le médicament fournies dans le\n'
                  'l application peut être exacte ou non, alors faites-le\n'
                  'ne prendre aucun médicament sur la base de\n'
                  'donné des informations. Doit consulter\n'
                  'médecin avant de consommer un médicament.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 30,
            ),
            Text(
              'AVIS DE NON-RESPONSABILITÉ',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Veuillez lire attentivement cet avis de non-responsabilité avant d utiliser l application de scanne de médicaments.'
                  '\n L application de scanne de médicaments est conçue pour vous aider à identifier les médicaments en scannant leur code-barres ou en saisissant leur nom. '
                  'Elle ne doit pas être utilisée comme un substitut à l avis d un professionnel de la santé.\n Les informations '
                  'fournies par l application de scanne de médicaments sont à titre informatif uniquement et ne doivent pas être considérées comme des conseils médicaux.'
                  '\'Il est important de toujours consulter un professionnel de la santé avant de prendre un médicament, quel que soit le médicament.'
                  '\n L application de scanne de médicaments ne peut pas garantir l exactitude des informations qu elle fournit. '
                  'Les informations sur les médicaments peuvent changer au fil du temps et il est possible que l application ne soit pas à jour.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                  activeColor: Colors.green,
                ),
                Text(
                  'J\'ai lu toutes les informations et je suis d accord',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            SizedBox(
              height: 53,
              width: 376,
              child: ElevatedButton(
                onPressed: isChecked
                    ? () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => HomeScreen()));
                }
                    : null, // Disable the button if checkbox is not checked
                child: Text(
                  'Commencer',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,

                    color: Colors.white
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}