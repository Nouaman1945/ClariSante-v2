import 'package:flutter/material.dart';
import '../../models/medicine.dart';

class MedicineDetailsScreen extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailsScreen({Key? key, required this.medicine}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Medicine Details'),
        backgroundColor: Color(0xFFFC7B32),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: _buildDetails(),
        ),
      ),
    );
  }

  List<Widget> _buildDetails() {
    final details = {
      'Medicine Name': medicine.medicineName,
      'Dosage': medicine.dosage,
      'Type': medicine.medicineType,
      if (medicine.intervalValue != null) 'Interval': medicine.intervalValue.toString(),
      if (medicine.selectedTimes != null && medicine.selectedTimes!.isNotEmpty) 'Selected Times': medicine.selectedTimes!.join(", "),
      if (medicine.selectedDays != null && medicine.selectedDays!.isNotEmpty) 'Selected Days': medicine.selectedDays!.join(", "),
      if (medicine.intakeDays != null) 'Intake Days': medicine.intakeDays.toString(),
      if (medicine.pauseDays != null) 'Pause Days': medicine.pauseDays.toString(),
      if (medicine.reminderTime != null) 'Reminder Time': _formatTime(medicine.reminderTime!),
    };

    return details.entries.map((entry) => _buildDetail(entry.key, entry.value)).toList();
  }

  Widget _buildDetail(String label, String value) {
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

  String _formatTime(TimeOfDay time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}