import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projectt/screens/HomeScreen.dart';

class Disclaimerarb extends StatefulWidget {
  const Disclaimerarb({super.key});

  @override
  _DisclaimerState createState() => _DisclaimerState();
}

class _DisclaimerState extends State<Disclaimerarb> {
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
                    'إخلاء المسؤولية',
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
              'تحذير:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'المعلومات المقدمة في تطبيق مسح الأدوية قد تكون دقيقة أو غير دقيقة، '
                  'لذلك لا تتناول أي دواء بناءً على المعلومات المقدمة. '
                  'يجب دائمًا استشارة الطبيب قبل تناول أي دواء.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            const Text(
              'إخلاء المسؤولية',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'يرجى قراءة إخلاء المسؤولية هذا بعناية قبل استخدام تطبيق مسح الأدوية. '
                  'التطبيق مصمم لمساعدتك في التعرف على الأدوية من خلال مسح الباركود الخاص بها أو عن طريق إدخال اسمها. '
                  'لا ينبغي استخدامه كبديل عن استشارة متخصص طبي. '
                  'المعلومات المقدمة من التطبيق هي لأغراض توضيحية فقط ولا ينبغي اعتبارها نصائح طبية. '
                  'من المهم دائمًا استشارة أخصائي الرعاية الصحية قبل تناول أي دواء. '
                  'تطبيق مسح الأدوية لا يمكنه ضمان دقة المعلومات التي يوفرها، لأن معلومات الأدوية قد تتغير مع مرور الوقت، ومن الممكن أن التطبيق غير محدث.',
              style: TextStyle(
                fontSize: 15,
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
                  'لقد قرأت كل المعلومات وأنا موافق',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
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
                    : null, // تعطيل الزر إذا لم يتم تحديد خانة الاختيار
                child: const Text(
                  'ابدأ',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.cyanAccent,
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
