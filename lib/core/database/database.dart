import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import '../../features/calculator/domain/gpa.dart';

import '../../features/planner/plan.dart';

import '../../features/tasks/task.dart';

part 'database.g.dart';

@DataClassName('TaskRow')
class TaskRows extends Table {
  TextColumn get title => text()();
  TextColumn get course => text()();
  DateTimeColumn get due => dateTime()();
  IntColumn get priority => integer()();
  BoolColumn get done => boolean()();
}

@DataClassName('PlanRow')
class PlanRows extends Table {
  IntColumn get term => integer()();
  TextColumn get code => text()();
  IntColumn get units => integer()();
  TextColumn get letter => text()();
}

@DataClassName('TargetRow')
class TargetRows extends Table {
  RealColumn get target => real()();
}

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
  BoolColumn get elective => boolean().withDefault(const Constant(false))();
}

@DataClassName('Pref')
class Prefs extends Table {
  IntColumn get id => integer()();
  IntColumn get policy => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('GradeRow')
class GradeRows extends Table {
  TextColumn get letter => text()();
  RealColumn get minScore => real()();
  RealColumn get points => real()();
}

@DriftDatabase(tables: [SemesterRows, CourseRows, Prefs, GradeRows, PlanRows, TargetRows, TaskRows])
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
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) await m.createTable(gradeRows);
          if (from < 3) await m.addColumn(courseRows, courseRows.elective);
          if (from < 4) {
            await m.createTable(planRows);
            await m.createTable(targetRows);
          }
          if (from < 5) await m.createTable(taskRows);
        },
      );

  Future<List<StudyTask>> loadTasks() async => [
        for (final r in await select(taskRows).get())
          StudyTask(r.title, r.course, r.due, r.priority, r.done),
      ];

  Future<void> saveTasks(List<StudyTask> tasks) => transaction(() async {
        await delete(taskRows).go();
        for (final t in tasks) {
          await into(taskRows).insert(TaskRowsCompanion.insert(
              title: t.title, course: t.course, due: t.due, priority: t.priority, done: t.done));
        }
      });

  Future<Plan> loadPlan() async {
    final rows = await select(planRows).get();
    final target = await select(targetRows).getSingleOrNull();
    return Plan(
      target: target?.target,
      courses: [for (final r in rows) PlannedCourse(r.term, r.code, r.units, r.letter)],
    );
  }

  Future<void> savePlan(Plan plan) => transaction(() async {
        await delete(planRows).go();
        await delete(targetRows).go();
        for (final c in plan.courses) {
          await into(planRows).insert(PlanRowsCompanion.insert(
              term: c.term, code: c.code, units: c.units, letter: c.letter));
        }
        final target = plan.target;
        if (target != null) {
          await into(targetRows).insert(TargetRowsCompanion.insert(target: target));
        }
      });

  Future<List<GradeBand>> loadScale() async {
    final rows = await (select(gradeRows)..orderBy([(t) => OrderingTerm.desc(t.minScore)])).get();
    return rows.isEmpty
        ? fivePointScale
        : [for (final r in rows) GradeBand(r.minScore, r.letter, r.points)];
  }

  Future<void> saveScale(List<GradeBand> scale) => transaction(() async {
        await delete(gradeRows).go();
        for (final b in scale) {
          await into(gradeRows).insert(
              GradeRowsCompanion.insert(letter: b.letter, minScore: b.min, points: b.points));
        }
      });

  Future<List<Semester>> load() async {
    final semesters = await (select(semesterRows)..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    final courses = await (select(courseRows)..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    return [
      for (final s in semesters)
        Semester(s.name, [
          for (final c in courses.where((c) => c.semesterId == s.id))
            Course(code: c.code, title: c.title, units: c.units, ca: c.ca, exam: c.exam, elective: c.elective),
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
              elective: Value(c.elective),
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
