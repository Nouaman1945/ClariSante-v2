import 'package:flutter/material.dart';

class Medicine {
  String medicineName;
  String dosage;
  String medicineType;
  int? intervalValue;
  List<String>? selectedTimes;
  List<int>? selectedDays;
  int? intakeDays;
  int? pauseDays;
  bool? isCyclicModeInDays;
  TimeOfDay? reminderTime;
  bool isReminderOff;

  Medicine({
    required this.medicineName,
    required this.dosage,
    required this.medicineType,
    this.intervalValue,
    this.selectedTimes,
    this.selectedDays,
    this.intakeDays,
    this.pauseDays,
    this.isCyclicModeInDays,
    required this.isReminderOff,
    this.reminderTime,
  });
}
