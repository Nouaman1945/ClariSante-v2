import 'package:flutter/material.dart';




class Medicine {

  final String medicineName;

  final String dosage;

  final String medicineType;

  final int intervalValue;

  final List<String> selectedTimes;

  final List<String> selectedDays;
  final int intakeDays;

  final int pauseDays;

  final TimeOfDay reminderTime;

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