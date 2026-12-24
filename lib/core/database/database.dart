import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import '../../features/calculator/domain/gpa.dart';

part 'database.g.dart';

@DataClassName('SemesterRow')
class SemesterRows extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CourseRow')
class CourseRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId => integer()();
  TextColumn get code => text()();
  TextColumn get title => text()();
  IntColumn get units => integer()();
  RealColumn get ca => real().nullable()();
  RealColumn get exam => real().nullable()();
}

@DataClassName('Pref')
class Prefs extends Table {
  IntColumn get id => integer()();
  IntColumn get policy => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [SemesterRows, CourseRows, Prefs])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(driftDatabase(
          name: 'cgpa',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ));

  @override
  int get schemaVersion => 1;

  Future<List<Semester>> load() async {
    final semesters = await (select(semesterRows)..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    final courses = await (select(courseRows)..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    return [
      for (final s in semesters)
        Semester(s.name, [
          for (final c in courses.where((c) => c.semesterId == s.id))
            Course(code: c.code, title: c.title, units: c.units, ca: c.ca, exam: c.exam),
        ]),
    ];
  }

  /// Replaces the saved records in one transaction, so a failure keeps the old ones.
  Future<void> save(List<Semester> semesters) => transaction(() async {
        await delete(courseRows).go();
        await delete(semesterRows).go();
        for (final (i, s) in semesters.indexed) {
          await into(semesterRows).insert(SemesterRowsCompanion(id: Value(i), name: Value(s.name)));
          for (final c in s.courses) {
            await into(courseRows).insert(CourseRowsCompanion.insert(
              semesterId: i,
              code: c.code,
              title: c.title,
              units: c.units,
              ca: Value(c.ca),
              exam: Value(c.exam),
            ));
          }
        }
      });

  Future<RepeatPolicy> loadPolicy() async {
    final row = await select(prefs).getSingleOrNull();
    return RepeatPolicy.values[row?.policy ?? 0];
  }

  Future<void> savePolicy(RepeatPolicy p) => into(prefs)
      .insertOnConflictUpdate(PrefsCompanion(id: const Value(0), policy: Value(p.index)));
}
