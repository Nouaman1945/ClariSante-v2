import 'package:flutter/material.dart';
import '../../models/medicine.dart';

class AddMedicineOverlay extends StatefulWidget {
  final Function(Medicine) onAddMedicine;

  AddMedicineOverlay({Key? key, required this.onAddMedicine}) : super(key: key);

  @override
  _AddMedicineOverlayState createState() => _AddMedicineOverlayState();
}

class _AddMedicineOverlayState extends State<AddMedicineOverlay> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _medicineNameController = TextEditingController();
  double _dosage = 1.0;
  String _selectedMedicineType = 'pills';
  String _selectedFrequency = 'Once daily';
  String _selectedMoreOption = 'Cycle mode';
  double _numberOfTimes = 3.0;
  List<bool> _selectedDays = List.generate(7, (_) => false);
  List<TimeOfDay> _selectedTimes = List.generate(10, (_) => TimeOfDay.now());
  double _intakeDays = 1.0;
  double _pauseDays = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Medicine',
          style: TextStyle(color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.cyan], // Les couleurs du dégradé
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _medicineNameController,
                  decoration: InputDecoration(labelText: 'Medicine Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the medicine name';
                    }
                    return null;
                  },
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
                      ] // Ensure these are unique
                          .map((type) =>
                              DropdownMenuItem(value: type, child: Text(type)))
                          .toList(),
                      onChanged: (value) => setState(
                          () => _selectedMedicineType = value.toString()),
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
                if (_selectedFrequency == 'Once daily') ...[
                  SizedBox(height: 16.0),
                  _buildTimePicker(0),
                ] else if (_selectedFrequency == 'Twice daily') ...[
                  SizedBox(height: 16.0),
                  _buildTimePicker(0),
                  SizedBox(height: 16.0),
                  _buildTimePicker(1),
                ] else if (_selectedFrequency == 'Other') ...[
                  SizedBox(height: 16.0),
                  InputDecorator(
                    decoration: InputDecoration(labelText: 'More Options'),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedMoreOption,
                        items: [
                          'Cycle mode',
                          'Multiple times daily',
                          'Specific days of the week'
                        ]
                            .map((option) => DropdownMenuItem(
                                value: option, child: Text(option)))
                            .toList(),
                        onChanged: (value) => setState(
                            () => _selectedMoreOption = value.toString()),
                        isExpanded: true,
                      ),
                    ),
                  ),
                  if (_selectedMoreOption == 'Cycle mode') ...[
                    SizedBox(height: 16.0),
                    _buildNumberInput('Intake Days', _intakeDays, 1.0, 90.0),
                    SizedBox(height: 16.0),
                    _buildNumberInput('Pause Days', _pauseDays, 1.0, 90.0),
                  ] else if (_selectedMoreOption == 'Multiple times daily') ...[
                    SizedBox(height: 16.0),
                    _buildNumberInput(
                        'Number of Times', _numberOfTimes, 3.0, 10.0),
                    for (int i = 0; i < _numberOfTimes; i++) ...[
                      SizedBox(height: 16.0),
                      _buildTimePicker(i),
                    ],
                  ] else if (_selectedMoreOption ==
                      'Specific days of the week') ...[
                    SizedBox(height: 16.0),
                    _buildDaySelector(),
                    SizedBox(height: 16.0),
                    _buildTimePicker(0),
                  ],
                ],
                SizedBox(height: 16.0),
                ElevatedButton(
                  onPressed: _saveMedicine,
                  child: Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimePicker(int index) {
    return ListTile(
      title: Text('Select Time ${index + 1}'),
      trailing: Text(_selectedTimes[index].format(context)),
      onTap: () async {
        final selectedTime = await showTimePicker(
          context: context,
          initialTime: _selectedTimes[index],
        );
        if (selectedTime != null) {
          setState(() {
            _selectedTimes[index] = selectedTime;
          });
        }
      },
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
                  case 'Intake Days':
                    _intakeDays = newValue;
                    break;
                  case 'Pause Days':
                    _pauseDays = newValue;
                    break;
                  case 'Number of Times':
                    _numberOfTimes = newValue;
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

  Widget _buildDaySelector() {
    final daysOfWeek = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Wrap(
      spacing: 8.0,
      children: List<Widget>.generate(7, (index) {
        return ChoiceChip(
          label: Text(daysOfWeek[index]),
          selected: _selectedDays[index],
          onSelected: (selected) {
            setState(() {
              _selectedDays[index] = selected;
            });
          },
        );
      }),
    );
  }

  void _saveMedicine() {
    if (_formKey.currentState!.validate()) {
      // Create a new Medicine object with the entered details
      Medicine newMedicine = Medicine(
        medicineName: _medicineNameController.text,
        dosage: _dosage.round().toString(),
        medicineType: _selectedMedicineType,
        intervalValue: _selectedFrequency == 'Cycle mode'
            ? _intakeDays.round()
            : _numberOfTimes.round(),
        selectedTimes: _selectedFrequency == 'Multiple times daily'
            ? _selectedTimes
                .sublist(0, _numberOfTimes.round())
                .map((time) => time.format(context))
                .toList()
            : [],
        selectedDays: _selectedFrequency == 'Specific days of the week'
            ? _selectedDays
                .asMap()
                .entries
                .where((entry) => entry.value)
                .map((entry) => entry.key.toString())
                .toList()
            : [],
        intakeDays: _intakeDays.round(),
        pauseDays: _pauseDays.round(),
        isReminderOff: true,
      );

      // Call the callback function to notify the parent about the new medicine
      widget.onAddMedicine(newMedicine);

      // Close the overlay
      Navigator.pop(context);
    }
  }
}
