import 'package:flutter/material.dart';

class Medicine {
  String medicineName;
  String dosage;
  String medicineType;
  int intervalValue;
  List<String> selectedTimes;
  List<int> selectedDays;
  int intakeDays;
  int pauseDays;
  TimeOfDay reminderTime;
  bool isReminderOff;

  Medicine({
    required this.medicineName,
    required this.dosage,
    required this.medicineType,
    this.intervalValue = 0,
    this.selectedTimes = const [],
    this.selectedDays = const [],
    this.intakeDays = 0,
    this.pauseDays = 0,
    required this.isReminderOff,
    this.reminderTime = const TimeOfDay(hour: 0, minute: 0),
  });
}