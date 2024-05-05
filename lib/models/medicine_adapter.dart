import 'package:hive/hive.dart';
import 'medicine.dart';

class MedicineAdapter extends TypeAdapter<Medicine> {
  @override
  final typeId = 0;

  @override
  Medicine read(BinaryReader reader) {
    return Medicine(
      medicineName: reader.read(),
      dosage: reader.read(),
      medicineType: reader.read(),
      intervalValue: reader.read(),
      selectedTimes: reader.read(),
      selectedDays: reader.read(),
      intakeDays: reader.read(),
      pauseDays: reader.read(),
      isReminderOff: reader.read(),
      reminderTime: reader.read(),
    );
  }

  @override
  void write(BinaryWriter writer, Medicine obj) {
    writer
      ..write(obj.medicineName)
      ..write(obj.dosage)
      ..write(obj.medicineType)
      ..write(obj.intervalValue)
      ..write(obj.selectedTimes)
      ..write(obj.selectedDays)
      ..write(obj.intakeDays)
      ..write(obj.pauseDays)
      ..write(obj.isReminderOff)
      ..write(obj.reminderTime);
  }
}