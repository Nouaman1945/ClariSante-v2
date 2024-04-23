import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String text; // The text obtained from the scan
  final String medicineInfo; // Information about the scanned medicine, if available

  ResultScreen({required this.text, this.medicineInfo = ''});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scan Results'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Scanned Text:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(text),
            SizedBox(height: 20),
            if (medicineInfo.isNotEmpty) ...[
              Text('Medicine Information:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(medicineInfo),
            ] else ...[
              Text('No additional information found for this text.')
            ],
          ],
        ),
      ),
    );
  }
}
