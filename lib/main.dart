import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app.dart';
import 'core/database/database.dart';
import 'features/calculator/application/records.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  final records = await db.load();
  final policy = await db.loadPolicy();
  final scale = await db.loadScale();
  final plan = await db.loadPlan();
  runApp(ProviderScope(
    overrides: [
      databaseProvider.overrideWithValue(db),
      initialRecordsProvider.overrideWithValue(records),
      initialPolicyProvider.overrideWithValue(policy),
      initialScaleProvider.overrideWithValue(scale),
      initialPlanProvider.overrideWithValue(plan),
    ],
    child: const CgpaApp(),
  ));
}
