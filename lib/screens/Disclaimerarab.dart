import 'package:flutter/material.dart';
import 'package:projectt/screens/HomeScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Disclaimerarb extends StatefulWidget {
  const Disclaimerarb({Key? key}) : super(key: key);

  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimerarb> {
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
                    Text('إخلاء المسؤولية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                    SizedBox(height: screenHeight * 0.02),
                    Text('تحذير:', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: Colors.red)),
                    SizedBox(height: screenHeight * 0.02),
                    Text('المعلومات المقدمة في تطبيق مسح الأدوية قد تكون دقيقة أو غير دقيقة, لذلك لا تتناول أي دواء بناءً على المعلومات المقدمة. يجب دائمًا استشارة الطبيب قبل تناول أي دواء.',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.red),
                        textAlign: TextAlign.justify),
                    SizedBox(height: screenHeight * 0.03),
                    Text('إخلاء المسؤولية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: screenHeight * 0.02),
                    SingleChildScrollView(
                      child: Text('يرجى قراءة إخلاء المسؤولية هذا بعناية قبل استخدام تطبيق مسح الأدوية.'
                          ' التطبيق مصمم لمساعدتك في التعرف على الأدوية من خلال مسح الباركود الخاص بها أو عن طريق إدخال اسمها. '
                          'لا ينبغي استخدامه كبديل عن استشارة متخصص طبي. المعلومات المقدمة من التطبيق هي لأغراض توضيحية فقط ولا ينبغي اعتبارها نصائح طبية.'
                          'من المهم دائمًا استشارة أخصائي الرعاية الصحية قبل تناول أي دواء. '
                          'تطبيق مسح الأدوية لا يمكنه ضمان دقة المعلومات التي يوفرها. '
                          'معلومات الأدوية قد تتغير مع مرور الوقت ومن الممكن أن التطبيق غير محدث.',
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
                  title: Text("لقد قرأت كل المعلومات وأنا موافق", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.green)),
                  value: isChecked,
                  onChanged: (value) {
                    setState(() => isChecked = value!);
                  },
                  activeColor: Colors.green,
                  controlAffinity: ListTileControlAffinity.leading,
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
                      child: Text('ابدأ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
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