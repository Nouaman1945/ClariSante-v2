import 'package:flutter/material.dart';
import 'add_medicine_overlay.dart';
import 'MedicineDetailsScreen.dart';
import '../models/medicine.dart';

class PillsAlertScreen extends StatefulWidget {
  const PillsAlertScreen({Key? key}) : super(key: key);

  @override
  _PillsAlertScreenState createState() => _PillsAlertScreenState();
}

class _PillsAlertScreenState extends State<PillsAlertScreen> {
  List<Medicine> medicines = [];

  // Function to add a new medicine to the list
  void addMedicine(Medicine medicine) {
    setState(() {
      medicines.add(medicine);
    });
  }

  // Function to view details for a specific medicine
  void viewDetails(Medicine medicine) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MedicineDetailsScreen(medicine: medicine),
      ),
    );
  }

  // Function to build frequency details based on medicine properties
  Widget _buildFrequencyDetails(Medicine medicine) {
    if (medicine.isCyclicModeInDays != null) {
      String details = 'Frequency: ${medicine.isCyclicModeInDays! ? 'Cyclic Mode' : 'Other'}';

      // Add additional details based on the frequency type
      if (medicine.isCyclicModeInDays!) {
        details += ', Intake Days: ${medicine.intakeDays}, Pause Days: ${medicine.pauseDays}';
      } else {
        // Add details for other frequency types if needed
        // For example, you can check other properties like selectedDays, selectedTimes, etc.
      }

      return Text(details);
    } else {
      return Container(); // or any other default widget if frequency details are not present
    }
  }

  @override
  Widget build(BuildContext context) {
    Color buttonColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.deepOrange
        : Colors.amber[100] ?? Colors.grey;

    Color iconColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.amber[100] ?? Colors.grey
        : Colors.deepOrange;

    return Scaffold(
      appBar: AppBar(
        title: Text('Medicine Reminders'),
        actions: [
          // Display the number of reminders in the app bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text(
                'Reminders: ${medicines.length}',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display a reminder at the top
            Container(
              padding: const EdgeInsets.all(16.0),
              alignment: Alignment.topCenter,
              child: Text(
                'Don\'t forget to take your medicine!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            if (medicines.isNotEmpty)
              Column(
                children: [
                  // Display the list of medicines
                  for (int index = 0; index < medicines.length; index++)
                    Card(
                      margin: EdgeInsets.all(8.0),
                      child: ListTile(
                        title: Text(
                          medicines[index].medicineName,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dosage: ${medicines[index].dosage}'),
                            Text('Type: ${medicines[index].medicineType}'),
                            _buildFrequencyDetails(medicines[index]), // Add frequency details
                            // ... other details ...
                          ],
                        ),
                        // Add switch to turn the reminder on/off
                        trailing: Switch(
                          value: !medicines[index].isReminderOff!,
                          onChanged: (value) {
                            setState(() {
                              medicines[index].isReminderOff = !value;
                            });
                          },
                        ),
                        // Make the reminder clickable to access details
                        onTap: () => viewDetails(medicines[index]),
                      ),
                    ),
                ],
              )
            else
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Your medicine reminders will appear here.'),
              ),
            SizedBox(height: 16.0),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Open the Add Medicine overlay
          showModalBottomSheet(
            context: context,
            builder: (context) => AddMedicineOverlay(onAddMedicine: addMedicine),
            isScrollControlled: true,
          );
        },
        child: Icon(Icons.add, color: iconColor),
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
    );
  }
}
