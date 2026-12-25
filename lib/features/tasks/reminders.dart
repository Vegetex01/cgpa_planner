import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'task.dart';

/// Android reminders at 9am the day before a task is due and on the day.
class Reminders {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static Future<void> _queue = Future.value();
  static bool _ready = false;

  /// Runs one at a time so two quick changes cannot overlap.
  static Future<void> sync(List<StudyTask> tasks) =>
      _queue = _queue.then((_) => _sync(tasks)).catchError((Object e) {
        debugPrint('Reminders failed: $e');
      });

  static Future<void> _sync(List<StudyTask> tasks) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    if (!_ready) {
      tzdata.initializeTimeZones();
      await _plugin.initialize(
          settings: const InitializationSettings(
              android: AndroidInitializationSettings('@mipmap/ic_launcher')));
      _ready = true;
    }
    await _plugin.cancelAll();
    final open = tasks.where((t) => !t.done).toList();
    if (open.isEmpty) return;
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    var id = 0;
    for (final t in open) {
      for (final early in [1, 0]) {
        final when = DateTime(t.due.year, t.due.month, t.due.day - early, 9);
        if (!when.isAfter(DateTime.now())) continue;
        await _plugin.zonedSchedule(
          id: id++,
          title: early == 1 ? 'Due tomorrow' : 'Due today',
          body: '${t.course} ${t.title}'.trim(),
          scheduledDate: tz.TZDateTime.from(when, tz.UTC),
          notificationDetails: const NotificationDetails(
              android: AndroidNotificationDetails('tasks', 'Task reminders')),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    }
  }
}
