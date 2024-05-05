import 'package:flutter/material.dart';
import '../../models/medicine.dart';

class EditMedicineOverlay extends StatefulWidget {
  final Medicine medicine;
  final Function(Medicine) onEditMedicine;

  EditMedicineOverlay(
      {Key? key, required this.medicine, required this.onEditMedicine})
      : super(key: key);

  @override
  _EditMedicineOverlayState createState() => _EditMedicineOverlayState();
}

class _EditMedicineOverlayState extends State<EditMedicineOverlay> {
  late TextEditingController _medicineNameController;
  late TextEditingController _dosageController;
  late String _selectedMedicineType;
  late String _selectedFrequency;
  late TimeOfDay _selectedTime;
  double _dosage = 1; // Declare _dosage as an instance variable

  @override
  void initState() {
    super.initState();
    _medicineNameController =
        TextEditingController(text: widget.medicine.medicineName);
    _selectedMedicineType = widget.medicine.medicineType;
    _selectedFrequency = 'Once daily'; // Set a default value, you can change it based on your requirements
    _selectedTime = TimeOfDay.now(); // Set a default value, you can change it based on your requirements
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Medicine'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _medicineNameController,
                decoration: InputDecoration(labelText: 'Medicine Name'),
              ),
              SizedBox(height: 16.0),
              _buildNumberInput('Dosage', _dosage, 1.0, 10.0),
              SizedBox(height: 16.0),
              InputDecorator(
                decoration: InputDecoration(labelText: 'Medicine Type'),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedMedicineType,
                    items: [
                      'pills',
                      'IU',
                      'ampoule(s)',
                      'application(s)',
                      'capsule(s)',
                      'drop(s)',
                      'gram(s)',
                      'injection(s)',
                      'milligram(s)',
                      'milliliter(s)',
                      'mm',
                      'packet(s)'
                    ]
                        .map((type) =>
                        DropdownMenuItem(value: type, child: Text(type)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedMedicineType = value.toString()),
                    isExpanded: true,
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              InputDecorator(
                decoration: InputDecoration(labelText: 'Frequency'),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedFrequency,
                    items: ['Once daily', 'Twice daily', 'Other']
                        .map((freq) =>
                        DropdownMenuItem(value: freq, child: Text(freq)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedFrequency = value.toString()),
                    isExpanded: true,
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  // Save edited medicine details
                  Medicine editedMedicine = Medicine(
                    medicineName: _medicineNameController.text,
                    dosage: _dosage.toString(),
                    medicineType: _selectedMedicineType,
                    intervalValue: 0,
                    // Update this based on your requirements
                    selectedTimes: [],
                    // Update this based on your requirements
                    selectedDays: [],
                    // Update this based on your requirements
                    intakeDays: 0,
                    // Update this based on your requirements
                    pauseDays: 0,
                    // Update this based on your requirements// Update this based on your requirements
                    isReminderOff: true, // Update this based on your requirements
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
      ),
    );
  }

  Widget _buildNumberInput(
      String label, double value, double minValue, double maxValue) {
    return Row(
      children: [
        Text(label),
        SizedBox(width: 16.0),
        Expanded(
          child: Slider(
            value: value,
            min: minValue,
            max: maxValue,
            divisions: (maxValue - minValue).round(),
            label: value.round().toString(),
            onChanged: (newValue) {
              setState(() {
                switch (label) {
                  case 'Dosage':
                    _dosage = newValue;
                    break;
                }
              });
            },
          ),
        ),
        SizedBox(width: 16.0),
        Text(value.round().toString()),
      ],
    );
  }
}