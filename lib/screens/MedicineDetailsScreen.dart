import 'package:flutter/material.dart';
import '../models/medicine.dart';
import 'edit_medicine_overlay.dart';

class MedicineDetailsScreen extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailsScreen({Key? key, required this.medicine}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Medicine Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildDetail('Medicine Name', medicine.medicineName),
            _buildDetail('Dosage', medicine.dosage),
            _buildDetail('Type', medicine.medicineType),
            if (medicine.intervalValue != null)
              _buildDetail('Interval', medicine.intervalValue.toString()),
            if (medicine.selectedTimes != null && medicine.selectedTimes!.isNotEmpty)
              _buildDetail('Selected Times', medicine.selectedTimes!.join(", ")),
            if (medicine.selectedDays != null && medicine.selectedDays!.isNotEmpty)
              _buildDetail('Selected Days', medicine.selectedDays!.join(", ")),
            if (medicine.intakeDays != null) _buildDetail('Intake Days', medicine.intakeDays.toString()),
            if (medicine.pauseDays != null) _buildDetail('Pause Days', medicine.pauseDays.toString()),
            if (medicine.isCyclicModeInDays != null)
              _buildDetail('Cyclic Mode In Days', medicine.isCyclicModeInDays.toString()),
            if (medicine.reminderTime != null) _buildDetail('Reminder Time', _formatTime(medicine.reminderTime!)),
            // Add a button to edit the reminder
            ElevatedButton(
              onPressed: () {
                _editReminder(context, medicine);
              },
              child: Text('Edit Reminder'),
            ),
            // Add a button to delete the reminder
            ElevatedButton(
              onPressed: () {
                _deleteReminder(context, medicine);
              },
              child: Text('Delete Reminder'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(value, style: TextStyle(fontSize: 16)),
        SizedBox(height: 8.0),
      ],
    );
  }

  String _formatTime(TimeOfDay time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }

  void _editReminder(BuildContext context, Medicine medicine) {
    // Open the edit overlay
    showModalBottomSheet(
      context: context,
      builder: (context) => EditMedicineOverlay(
        medicine: medicine,
        onEditMedicine: (editedMedicine) {
          // TODO: Implement logic to update the edited medicine
          // This is where you'll handle updating the medicine details
          Navigator.pop(context); // Close the overlay
        },
      ),
      isScrollControlled: true,
    );
  }

  void _deleteReminder(BuildContext context, Medicine medicine) {
    // Implement logic to delete the reminder
    // Remove the medicine from the list or data store
    // This is where you'll handle deleting the medicine
    Navigator.pop(context); // Close the details screen
  }
}
