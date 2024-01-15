import 'package:flutter/material.dart';
import 'package:projectt/screens/HomeScreen.dart';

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
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 60, bottom: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.warning_amber, color: Colors.red),
                      SizedBox(width: 10,),
                      Text(
                        'DISCLAIMER',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(width: 10,),
                      Icon(Icons.warning_amber, color: Colors.red),
                    ],
                  ),
                  SizedBox(height: 30,),
                  Text(
                    'Warning :',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(height: 15,),
                  Text(
                    'The medicine information given in the\n'
                        'app may or may not be accurate so do\n'
                        'not take any medicine on the basis of\n'
                        'given information. Must consult with\n'
                        'doctor before consuming any medicine.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30,),
                  Text(
                    'APPLICATION DISCLAIMER',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15,),
                  Text(
                    'Lorem Ipsum is simply dummy text of the\n printing and typesetting industry. Lorem\n Ipsum has been the industry\'s standard\n dummy text ever since the 1500s, when an\n unknown printer took a galley of type and\n scrambled it to make a type specimen\n book. It has survived not only five\n centuries, but also the leap into electronic\n typesetting, remaining essentially\n unchanged. It was popularised in the 1960s\n with the release of Letraset sheets\n containing Lorem Ipsum passages, and\n more recently with desktop publishing\n software like Aldus PageMaker including\n versions of Lorem Ipsum.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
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
                        'I have read all the information and agree.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  SizedBox(
                    height: 53,
                    width: 376,
                    child: ElevatedButton(
                      onPressed: isChecked
                          ? () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                      }
                          : null, // Disable the button if checkbox is not checked
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        primary: Color(0xFFFC7B32),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
