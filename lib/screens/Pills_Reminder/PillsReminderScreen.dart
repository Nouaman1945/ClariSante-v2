import 'package:flutter/material.dart';
import '../../models/medicine.dart';
import 'AddMedicineOverlay.dart';
import 'MedicineDetailsScreen.dart';
import 'EditMedicineOverlay.dart';

class PillsReminderScreen extends StatefulWidget {
  @override
  _PillsReminderScreenState createState() => _PillsReminderScreenState();
}

class _PillsReminderScreenState extends State<PillsReminderScreen> {
  List<Medicine> reminders = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Pills Reminders',style: TextStyle(color: Colors.white),),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan], // Les couleurs du dégradé
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),


        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text(
                'Reminders: ${reminders.length}',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text('Quote of the day'),
          ),
          Expanded(
            child: reminders.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      'You don\'t have any reminders yet.'),
                  Text(
                      ' Click the "+" button to add a new reminder.'),
                ],
              ),
            )
                : ListView.builder(
              itemCount: reminders.length,
              itemBuilder: (context, index) {
                final reminder = reminders[index];
                return ListTile(
                  leading: Switch(
                    value: !reminder.isReminderOff,
                    onChanged: (value) {
                      setState(() {
                        reminder.isReminderOff = !value;
                      });
                    },
                  ),
                  title: Text(
                      '${reminder.medicineName} (${reminder.medicineType})'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              MedicineDetailsScreen(medicine: reminder)),
                    );
                  },
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'Edit') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => EditMedicineOverlay(
                                  medicine: reminder,
                                  onEditMedicine: (editedMedicine) {
                                    setState(() {
                                      reminders[index] = editedMedicine;
                                    });
                                  })),
                        );
                      } else if (value == 'Delete') {
                        setState(() {
                          reminders.removeAt(index);
                        });
                      }
                    },
                    itemBuilder: (context) => <PopupMenuEntry<String>>[
                      const PopupMenuItem<String>(
                        value: 'Edit',
                        child: Text('Edit'),
                      ),
                      const PopupMenuItem<String>(
                        value: 'Delete',
                        child: Text('Delete'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    AddMedicineOverlay(onAddMedicine: (newMedicine) {
                      setState(() {
                        reminders.add(newMedicine);
                      });
                    })),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.cyan,
      ),
    );
  }
}