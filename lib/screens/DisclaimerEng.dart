import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projectt/screens/HomeScreen.dart';

class Disclaimereng extends StatefulWidget {
  const Disclaimereng({super.key});

  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimereng> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 60, bottom: 20),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.warning_amber, color: Colors.red),
                SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'DISCLAIMER',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.warning_amber, color: Colors.red),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'Warning:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'The information provided in the medication scanner app might be accurate or not, '
                  'so do not take any medication based on the information given. Always consult a doctor '
                  'before consuming any medication.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            const Text(
              'DISCLAIMER NOTICE',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'Please read this disclaimer carefully before using the medication scanner app. '
                  'The app is designed to help identify medications by scanning their barcodes or by entering their name. '
                  'It should not be used as a substitute for professional medical advice. '
                  'The information provided by the app is for informational purposes only and should not be considered medical advice. '
                  'Always consult a healthcare professional before taking any medication. '
                  'The medication scanner app cannot guarantee the accuracy of the information it provides, as medication information might change over time, and the app might not be up to date.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() => isChecked = value!);
                  },
                  activeColor: Colors.green,
                ),
                const Text(
                  "I have read all the information and I agree",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 53,
              width: 376,
              child: ElevatedButton(
                onPressed: isChecked
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomeScreen(),
                    ),
                  );
                }
                    : null, // Disable the button if checkbox is not checked
                child: const Text(
                  'Start',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
