// edit_medicine_overlay.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import for time picker
import '../models/medicine.dart';

class EditMedicineOverlay extends StatefulWidget {
  final Medicine medicine;
  final Function(Medicine) onEditMedicine;

  const EditMedicineOverlay({
    Key? key,
    required this.medicine,
    required this.onEditMedicine,
  }) : super(key: key);

  @override
  _EditMedicineOverlayState createState() => _EditMedicineOverlayState();
}

class _EditMedicineOverlayState extends State<EditMedicineOverlay> {
  late TextEditingController _medicineNameController;
  late TextEditingController _dosageController;
  late String _selectedMedicineType;
  bool _showMoreOptions = false;
  late String _selectedMoreOption;
  late String _selectedFrequency;
  late TimeOfDay _selectedTime; // Variable to store the selected time
  int? _intervalValue;
  List<String>? _selectedTimes;
  List<int>? _selectedDays; // Initialize with all days unselected
  int? _intakeDays;
  int? _pauseDays;
  bool? _isCyclicModeInDays;

  @override
  void initState() {
    super.initState();
    // Initialize controllers and selected values with existing medicine data
    _medicineNameController = TextEditingController(text: widget.medicine.medicineName);
    _dosageController = TextEditingController(text: widget.medicine.dosage);
    _selectedMedicineType = widget.medicine.medicineType;
    _selectedFrequency = 'Once daily'; // Set a default value, you can change it based on your requirements
    _selectedTime = TimeOfDay.fromDateTime(widget.medicine.selectedTimes != null
        ? DateFormat.Hm().parse(widget.medicine.selectedTimes![0])
        : DateTime.now());
    // Set other values based on existing medicine data
    // ...
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Edit Medicine',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.0),
            // Medicine Name
            TextFormField(
              controller: _medicineNameController,
              decoration: InputDecoration(labelText: 'Medicine Name'),
            ),
            SizedBox(height: 16.0),
            // Dosage
            TextFormField(
              controller: _dosageController,
              decoration: InputDecoration(labelText: 'Dosage'),
            ),
            SizedBox(height: 16.0),
            // Medicine Type Dropdown
            DropdownButtonFormField(
              value: _selectedMedicineType,
              items: ['Type 1', 'Type 2', 'Type 3']
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedMedicineType = value.toString()),
              decoration: InputDecoration(labelText: 'Medicine Type'),
            ),
            SizedBox(height: 16.0),
            // Frequency Dropdown
            DropdownButtonFormField(
              value: _selectedFrequency,
              items: ['Once daily', 'Twice daily', 'Other']
                  .map((freq) => DropdownMenuItem(value: freq, child: Text(freq)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedFrequency = value.toString()),
              decoration: InputDecoration(labelText: 'Frequency'),
            ),
            SizedBox(height: 16.0),
            // More Options Switch
            Row(
              children: [
                Text('More Options'),
                Switch(
                  value: _showMoreOptions,
                  onChanged: (value) => setState(() => _showMoreOptions = value),
                ),
              ],
            ),
            // Conditionally show more options based on the switch
            if (_showMoreOptions) ...[
              // Interval Value
              TextFormField(
                keyboardType: TextInputType.number,
                onChanged: (value) => setState(() => _intervalValue = int.tryParse(value)),
                decoration: InputDecoration(labelText: 'Interval Value'),
              ),
              SizedBox(height: 16.0),
              // Time Picker
              ListTile(
                title: Text('Select Time'),
                trailing: Text(_selectedTime.format(context)),
                onTap: () async {
                  TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: _selectedTime,
                  );
                  if (pickedTime != null && pickedTime != _selectedTime) {
                    setState(() => _selectedTime = pickedTime);
                  }
                },
              ),
              SizedBox(height: 16.0),
              // Selected Days
              Wrap(
                spacing: 8.0,
                children: List<Widget>.generate(
                  7,
                      (index) => FilterChip(
                    label: Text(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][index]),
                    onSelected: (selected) => setState(() => _selectedDays = selected ? [index] : null),
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              // Intake and Pause Days
              Row(
                children: [
                  Flexible(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      onChanged: (value) => setState(() => _intakeDays = int.tryParse(value)),
                      decoration: InputDecoration(labelText: 'Intake Days'),
                    ),
                  ),
                  SizedBox(width: 16.0),
                  Flexible(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      onChanged: (value) => setState(() => _pauseDays = int.tryParse(value)),
                      decoration: InputDecoration(labelText: 'Pause Days'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.0),
              // Cyclic Mode Switch
              Row(
                children: [
                  Text('Cyclic Mode'),
                  Switch(
                    value: _isCyclicModeInDays ?? false,
                    onChanged: (value) => setState(() => _isCyclicModeInDays = value),
                  ),
                ],
              ),
            ],
            ElevatedButton(
              onPressed: () {
                // Save edited medicine details
                Medicine editedMedicine = Medicine(
                  medicineName: _medicineNameController.text,
                  dosage: _dosageController.text,
                  medicineType: _selectedMedicineType,
                  intervalValue: _intervalValue,
                  selectedTimes: [_selectedTime.format(context)],
                  selectedDays: _selectedDays,
                  intakeDays: _intakeDays,
                  pauseDays: _pauseDays,
                  isCyclicModeInDays: _isCyclicModeInDays,
                  isReminderOff: true,
                );

                // Call the callback function to notify the parent about the edited medicine
                widget.onEditMedicine(editedMedicine);

                // Close the overlay
                Navigator.pop(context);
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
