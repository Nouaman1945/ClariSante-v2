import 'package:flutter/material.dart';
import 'package:projectt/screens/HomeScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Disclaimereng extends StatefulWidget {
  const Disclaimereng({Key? key}) : super(key: key);

  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimereng> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.all(8.0),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: screenHeight * 0.05),
                child: Column(
                  children: [
                    Text('DISCLAIMER', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                    SizedBox(height: screenHeight * 0.02),
                    Text('Warning:', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: Colors.red)),
                    SizedBox(height: screenHeight * 0.02),
                    Text('The information provided in the medication scanner app might be accurate or not, so do not take any medication based on the information given. Always consult a doctor before consuming any medication.',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.red),
                        textAlign: TextAlign.justify),
                    SizedBox(height: screenHeight * 0.03),
                    Text('DISCLAIMER NOTICE', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: screenHeight * 0.02),
                    SingleChildScrollView(
                      child: Text('Please read this disclaimer carefully before using the medication scanner app. The app is designed to help identify medications by scanning their barcodes or by entering their name. It should not be used as a substitute for professional medical advice. The information provided by the app is for informational purposes only and should not be considered medical advice. Always consult a healthcare professional before taking any medication. The medication scanner app cannot guarantee the accuracy of the information it provides, as medication information might change over time, and the app might not be up to date.',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.justify),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CheckboxListTile(
                  title: Text("I have read all the information and I agree", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.green)),
                  value: isChecked,
                  onChanged: (value) {
                    setState(() => isChecked = value!);
                  },
                  activeColor: Colors.green,
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isChecked
                          ? () async {
                        SharedPreferences prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('disclaimerAccepted', true);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                      }
                          : null,
                      child: Text('Start', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}