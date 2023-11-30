import 'package:flutter/material.dart';
import '../models/medicine.dart';

class AddMedicineOverlay extends StatefulWidget {
  final Function(Medicine) onAddMedicine;


  const AddMedicineOverlay({Key? key, required this.onAddMedicine}) : super(key: key);

  @override
  _AddMedicineOverlayState createState() => _AddMedicineOverlayState();
}

class _AddMedicineOverlayState extends State<AddMedicineOverlay> {
  late TextEditingController _medicineNameController;
  late TextEditingController _dosageController;
  String _selectedMedicineType = 'Capsule'; // Default type
  String _selectedFrequency = 'Once daily'; // Default frequency
  bool _showMoreOptions = false;
  String _selectedMoreOption = 'Interval';
  String? _intervalValue = '1'; // Default interval value
  TimeOfDay _selectedTime = TimeOfDay.now(); // Default time
  List<int> _selectedDays = List.generate(7, (index) => 0); // Default days
  List<String> _selectedTimes = [];
  late TextEditingController _intakeDaysController = TextEditingController();
  late TextEditingController _pauseDaysController;
  bool? _isCyclicModeInDays;
  int? _cyclicModeIntakeDays;
  int? _cyclicModePauseDays;
  TimeOfDay _onceReminderTime = TimeOfDay.now();
  TimeOfDay _secondReminderTime = TimeOfDay.now();
  List<String> _selectedTimees = [];


  @override
  void initState() {
    super.initState();
    final currentTime = TimeOfDay.now();
    final initialTime = currentTime.replacing(
      hour: (currentTime.hour + 2) % TimeOfDay.hoursPerDay,
      minute: currentTime.minute,
    );
    _medicineNameController = TextEditingController();
    _dosageController = TextEditingController();
    _intakeDaysController = TextEditingController();
    _pauseDaysController = TextEditingController();
    _isCyclicModeInDays = true;
    _secondReminderTime = initialTime;
    // Default value, change it as needed
  }

  @override
  void dispose() {
    _medicineNameController.dispose();
    _dosageController.dispose();
    _intakeDaysController.dispose();
    _pauseDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Medicine'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Medicine Name'),
              TextField(
                controller: _medicineNameController,
                decoration: InputDecoration(
                  hintText: 'Enter medicine name',
                ),
              ),
              SizedBox(height: 16.0),
              Text('Dosage'),
              TextField(
                controller: _dosageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter dosage',
                ),
              ),
              SizedBox(height: 16.0),
              Text('Medicine Type'),
              DropdownButton<String>(
                value: _selectedMedicineType,
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedMedicineType = newValue!;
                  });
                },
                items: [
                  'Ampoul',
                  'Application',
                  'Capsule',
                  'Drop',
                  'Gram',
                  'Injection',
                  'Milligram',
                  'Milliliter',
                  'mm',
                  'Packet',
                  'IU',
                ].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              SizedBox(height: 16.0),
              Text('Frequency'),
              DropdownButton<String>(
                value: _selectedFrequency,
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedFrequency = newValue!;
                    _showMoreOptions = _selectedFrequency == 'More options';
                  });
                },
                items: [
                  'Once daily',
                  'Twice daily',
                  'On demand (no reminder required)',
                  'More options',
                ].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              if (_showMoreOptions) ...[
                SizedBox(height: 16.0),
                Text('More Options'),
                DropdownButton<String>(
                  value: _selectedMoreOption,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedMoreOption = newValue!;
                    });
                  },
                  items: [
                    'Interval',
                    'Multiple times daily',
                    'Specific days of the week',
                    'Cyclic mode',
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
                SizedBox(height: 16.0),
                if (_selectedMoreOption == 'Interval') ...[
                  Text('Interval'),
                  _buildIntervalInput(),
                ],
                if (_selectedMoreOption == 'Multiple times daily') ...[
                  Text('Select times'),
                  SizedBox(height: 8.0),
                  _buildTimeSelector(),
                ],
                if (_selectedMoreOption == 'Specific days of the week') ...[
                  Text('Select days'),
                  SizedBox(height: 8.0),
                  _buildDaySelector(),
                ],
                if (_selectedMoreOption == 'Cyclic mode') ...[
                  Text('Intake Days'),
                  _buildCyclicModeInput(isIntake: true),
                  SizedBox(height: 8.0),
                  Text('Pause Days'),
                  _buildCyclicModeInput(isIntake: false),
                  SizedBox(height: 8.0),
                ],
              ],
              if (_selectedFrequency == 'Twice daily' || _selectedFrequency == 'Once daily') ...[
                SizedBox(height: 16.0),
                Text('Select Reminder Times'),
                if (_selectedFrequency == 'Twice daily') _buildReminderTwiceTimeSelector(),
                if (_selectedFrequency == 'Once daily') _buildReminderOnceTimeSelector(),
              ],
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  // Save medicine details
                  String medicineName = _medicineNameController.text;
                  String dosage = _dosageController.text;
                  String medicineType = _selectedMedicineType;

                  // Initialize additional options
                  int? intervalValue;
                  List<String>? selectedTimes;
                  List<int>? selectedDays;
                  int? intakeDays;
                  int? pauseDays;
                  bool? isCyclicModeInDays;

                  // Handle additional options based on frequency
                  if (_showMoreOptions) {
                    // Handle options based on _selectedMoreOption
                    if (_selectedMoreOption == 'Interval') {
                      // Save _intervalValue
                      intervalValue = int.tryParse(_intervalValue ?? '');
                    } else if (_selectedMoreOption == 'Multiple times daily') {
                      // Save selected times
                      selectedTimes = _selectedTimes;
                    } else if (_selectedMoreOption == 'Specific days of the week') {
                      // Save selected days
                      selectedDays = _selectedDays.toList(); // Make a copy of the list
                    }
                    else if (_selectedMoreOption == 'Cyclic mode') {
                      // Save cyclic mode values
                      intakeDays = _cyclicModeIntakeDays;
                      pauseDays = _cyclicModePauseDays;
                      isCyclicModeInDays = _isCyclicModeInDays;
                    } else {
                      // Handle other options
                    }
                  }

                  // Handle reminder times for twice daily frequency
                  if (_selectedFrequency == 'Twice daily') {
                    // Save selected reminder times
                    // _firstReminderTime and _secondReminderTime hold the selected times
                    // For simplicity, let's assume you want to store them as strings
                    String firstReminderTime = _selectedTime.format(context).toString();
                    String secondReminderTime = _secondReminderTime.format(context).toString();
                    // You can use these strings as needed in your Medicine object
                  }

                  // Handle reminder time for once daily frequency
                  if (_selectedFrequency == 'Once daily') {
                    // Save selected once daily reminder time
                    // _onceReminderTime holds the selected time
                    String onceReminderTime = _onceReminderTime.format(context).toString();
                    // You can use this string as needed in your Medicine object
                  }

                  // Create a Medicine object
                  Medicine newMedicine = Medicine(
                    medicineName: medicineName,
                    dosage: dosage,
                    medicineType: medicineType,
                    intervalValue: intervalValue,
                    selectedTimes: selectedTimes,
                    selectedDays: selectedDays,
                    intakeDays: intakeDays,
                    pauseDays: pauseDays,
                    isCyclicModeInDays: isCyclicModeInDays,
                    isReminderOff: true,
                  );

                  // Pass the new medicine back to PillsAlertScreen
                  widget.onAddMedicine(newMedicine);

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

  Widget _buildIntervalInput() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: (value) {
              _intervalValue = value;
            },
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Enter interval',
            ),
          ),
        ),
        SizedBox(width: 8.0),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _isCyclicModeInDays = !_isCyclicModeInDays!;
            });
          },
          child: Text(_isCyclicModeInDays! ? 'Days' : 'Hours'),
        ),
      ],
    );
  }

  Future<void> _selectTimeAndUpdateList(int index) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTimes.isNotEmpty
          ? TimeOfDay.fromDateTime(DateTime.parse(_selectedTimes[index]))
          : TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        _selectedTimes[index] = pickedTime.format(context);
      });
    }
  }


  Widget _buildTimeSelector() {
    int selectedTimesCount = _selectedTimes.length;

    return Column(
      children: [
        Text('Select number of times'),
        DropdownButton<int>(
          value: selectedTimesCount,
          onChanged: (int? newValue) {
            if (newValue != null) {
              setState(() {
                selectedTimesCount = newValue;
                _selectedTimes = List.generate(
                  selectedTimesCount,
                      (index) => TimeOfDay(
                    hour: 8 + index * 2, // Start from 8 AM with a 2-hour interval
                    minute: 0,
                  ).format(context),
                ).toList();
              });
            }
          },
          items: List.generate(8, (index) => index + 3)
              .map<DropdownMenuItem<int>>((int value) {
            return DropdownMenuItem<int>(
              value: value,
              child: Text(value.toString()),
            );
          }).toList(),
        ),
        SizedBox(height: 8.0),
        Text('Selected Times'),
        for (int i = 0; i < selectedTimesCount; i++) ...[
          ElevatedButton(
            onPressed: () async {
              await _selectTimeAndUpdateList(i);
            },
            child: Text('Select Time ${i + 1}: ${_selectedTimes[i]}'),
          ),
          SizedBox(height: 8.0),
        ],
      ],
    );
  }







  Widget _buildDaySelector() {
    return Wrap(
      spacing: 8.0,
      children: List.generate(7, (index) {
        return ChoiceChip(
          label: Text(_getDayName(index)),
          selected: _selectedDays[index] == 1,
          onSelected: (selected) {
            setState(() {
              _selectedDays[index] = selected ? 1 : 0;
            });
          },
        );
      }),
    );
  }


  Widget _buildCyclicModeInput({required bool isIntake}) {
    return TextField(
      onChanged: (value) {
        if (isIntake) {
          _cyclicModeIntakeDays = int.tryParse(value);
        } else {
          _cyclicModePauseDays = int.tryParse(value);
        }
      },
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: isIntake ? 'Intake days' : 'Pause days',
      ),
    );
  }


  Widget _buildReminderOnceTimeSelector() {
    return Column(
      children: [
        Text('Reminder Time'),
        if (_selectedFrequency == 'Once daily') ...[
          ElevatedButton(
            onPressed: () async {
              TimeOfDay? pickedTime = await showTimePicker(
                context: context,
                initialTime: _onceReminderTime,
              );

              if (pickedTime != null && pickedTime != _onceReminderTime) {
                setState(() {
                  _onceReminderTime = pickedTime;
                });
              }
            },
            child: Text('Select Time: ${_onceReminderTime.format(context)}'),
          ),
        ],
      ],
    );
  }

  Widget _buildReminderTwiceTimeSelector() {
    return Column(
      children: [
        Text('First Reminder Time'),
        if (_selectedFrequency == 'Twice daily') ...[
          ElevatedButton(
            onPressed: () async {
              await _selectFirstTime();
            },
            child: Text('Select Time: ${_selectedTime.format(context).toString()}'),
          ),
          SizedBox(height: 16.0),
          Text('Second Reminder Time'),
          ElevatedButton(
            onPressed: () async {
              await _selectSecondTime();
            },
            child: Text('Select Time: ${_secondReminderTime.format(context).toString()}'),
          ),
        ],
      ],
    );
  }


  Future<void> _selectFirstTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
      });
    }
  }

  Future<void> _selectSecondTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _secondReminderTime,
    );

    if (pickedTime != null) {
      setState(() {
        _secondReminderTime = pickedTime;
      });
    }
  }

  String _getDayName(int dayIndex) {
    switch (dayIndex) {
      case 0:
        return 'Sun';
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      default:
        return '';
    }
  }
}