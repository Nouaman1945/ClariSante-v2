import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/medicine.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> scheduleNotification(Medicine medicine) async {
  var scheduledNotificationDateTime = DateTime.now().add(Duration(hours: 1)); // set the DateTime for the reminder here
  var androidPlatformChannelSpecifics = AndroidNotificationDetails(
    'reminder_channel_id', 'Reminder Channel', 'Channel for reminders',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: false,
  );
  var iOSPlatformChannelSpecifics = IOSNotificationDetails();
  var platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics);
  await flutterLocalNotificationsPlugin.schedule(
      0,
      'Reminder',
      'It\'s time to take ${medicine.medicineName}',
      scheduledNotificationDateTime,
      platformChannelSpecifics);
}