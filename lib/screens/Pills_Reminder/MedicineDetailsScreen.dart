import 'package:flutter/material.dart';
import '../../models/medicine.dart';

class MedicineDetailsScreen extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailsScreen({Key? key, required this.medicine}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: buildBody(),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text('Medicine Details'),
      backgroundColor: Color(0xFFFC7B32),
    );
  }

  Widget buildBody() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: buildDetails(),
      ),
    );
  }

  List<Widget> buildDetails() {
    final details = {
      'Medicine Name': medicine.medicineName,
      'Dosage': medicine.dosage,
      'Type': medicine.medicineType,
      if (medicine.intervalValue != null) 'Interval': medicine.intervalValue.toString(),
      if (medicine.selectedTimes != null && medicine.selectedTimes!.isNotEmpty) 'Selected Times': medicine.selectedTimes!.join(", "),
      if (medicine.selectedDays != null && medicine.selectedDays!.isNotEmpty) 'Selected Days': medicine.selectedDays!.join(", "),
      if (medicine.intakeDays != null) 'Intake Days': medicine.intakeDays.toString(),
      if (medicine.pauseDays != null) 'Pause Days': medicine.pauseDays.toString(),
      if (medicine.reminderTime != null) 'Reminder Time': formatTime(medicine.reminderTime!),
    };

    return details.entries.map((entry) => buildDetail(entry.key, entry.value)).toList();
  }

  Widget buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  String formatTime(TimeOfDay time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}