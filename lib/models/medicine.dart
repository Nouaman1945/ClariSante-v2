import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'medicine.g.dart';

class Medicine {

  @HiveType(typeId: 0)

  @HiveField(0)
  final String medicineName;
  @HiveField(1)
  final String dosage;
  @HiveField(2)
  final String medicineType;
  @HiveField(3)
  final int intervalValue;
  @HiveField(4)
  final List<String> selectedTimes;
  @HiveField(5)
  final List<String> selectedDays;
  @HiveField(6)
  final int intakeDays;
  @HiveField(7)
  final int pauseDays;
  @HiveField(8)
  final TimeOfDay reminderTime;
  @HiveField(9)
  final bool isReminderOff;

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