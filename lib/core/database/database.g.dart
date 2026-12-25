// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SemesterRowsTable extends SemesterRows
    with TableInfo<$SemesterRowsTable, SemesterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemesterRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semester_rows';
  @override
  VerificationContext validateIntegrity(Insertable<SemesterRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SemesterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SemesterRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $SemesterRowsTable createAlias(String alias) {
    return $SemesterRowsTable(attachedDatabase, alias);
  }
}

class SemesterRow extends DataClass implements Insertable<SemesterRow> {
  final int id;
  final String name;
  const SemesterRow({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  SemesterRowsCompanion toCompanion(bool nullToAbsent) {
    return SemesterRowsCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory SemesterRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SemesterRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  SemesterRow copyWith({int? id, String? name}) => SemesterRow(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  SemesterRow copyWithCompanion(SemesterRowsCompanion data) {
    return SemesterRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SemesterRow(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SemesterRow && other.id == this.id && other.name == this.name);
}

class SemesterRowsCompanion extends UpdateCompanion<SemesterRow> {
  final Value<int> id;
  final Value<String> name;
  const SemesterRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  SemesterRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<SemesterRow> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  SemesterRowsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return SemesterRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemesterRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $CourseRowsTable extends CourseRows
    with TableInfo<$CourseRowsTable, CourseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _semesterIdMeta =
      const VerificationMeta('semesterId');
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
      'semester_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitsMeta = const VerificationMeta('units');
  @override
  late final GeneratedColumn<int> units = GeneratedColumn<int>(
      'units', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _caMeta = const VerificationMeta('ca');
  @override
  late final GeneratedColumn<double> ca = GeneratedColumn<double>(
      'ca', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _examMeta = const VerificationMeta('exam');
  @override
  late final GeneratedColumn<double> exam = GeneratedColumn<double>(
      'exam', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _electiveMeta =
      const VerificationMeta('elective');
  @override
  late final GeneratedColumn<bool> elective = GeneratedColumn<bool>(
      'elective', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("elective" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, semesterId, code, title, units, ca, exam, elective];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_rows';
  @override
  VerificationContext validateIntegrity(Insertable<CourseRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semester_id')) {
      context.handle(
          _semesterIdMeta,
          semesterId.isAcceptableOrUnknown(
              data['semester_id']!, _semesterIdMeta));
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('units')) {
      context.handle(
          _unitsMeta, units.isAcceptableOrUnknown(data['units']!, _unitsMeta));
    } else if (isInserting) {
      context.missing(_unitsMeta);
    }
    if (data.containsKey('ca')) {
      context.handle(_caMeta, ca.isAcceptableOrUnknown(data['ca']!, _caMeta));
    }
    if (data.containsKey('exam')) {
      context.handle(
          _examMeta, exam.isAcceptableOrUnknown(data['exam']!, _examMeta));
    }
    if (data.containsKey('elective')) {
      context.handle(_electiveMeta,
          elective.isAcceptableOrUnknown(data['elective']!, _electiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      semesterId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}semester_id'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      units: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}units'])!,
      ca: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}ca']),
      exam: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}exam']),
      elective: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}elective'])!,
    );
  }

  @override
  $CourseRowsTable createAlias(String alias) {
    return $CourseRowsTable(attachedDatabase, alias);
  }
}

class CourseRow extends DataClass implements Insertable<CourseRow> {
  final int id;
  final int semesterId;
  final String code;
  final String title;
  final int units;
  final double? ca;
  final double? exam;
  final bool elective;
  const CourseRow(
      {required this.id,
      required this.semesterId,
      required this.code,
      required this.title,
      required this.units,
      this.ca,
      this.exam,
      required this.elective});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semester_id'] = Variable<int>(semesterId);
    map['code'] = Variable<String>(code);
    map['title'] = Variable<String>(title);
    map['units'] = Variable<int>(units);
    if (!nullToAbsent || ca != null) {
      map['ca'] = Variable<double>(ca);
    }
    if (!nullToAbsent || exam != null) {
      map['exam'] = Variable<double>(exam);
    }
    map['elective'] = Variable<bool>(elective);
    return map;
  }

  CourseRowsCompanion toCompanion(bool nullToAbsent) {
    return CourseRowsCompanion(
      id: Value(id),
      semesterId: Value(semesterId),
      code: Value(code),
      title: Value(title),
      units: Value(units),
      ca: ca == null && nullToAbsent ? const Value.absent() : Value(ca),
      exam: exam == null && nullToAbsent ? const Value.absent() : Value(exam),
      elective: Value(elective),
    );
  }

  factory CourseRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseRow(
      id: serializer.fromJson<int>(json['id']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
      code: serializer.fromJson<String>(json['code']),
      title: serializer.fromJson<String>(json['title']),
      units: serializer.fromJson<int>(json['units']),
      ca: serializer.fromJson<double?>(json['ca']),
      exam: serializer.fromJson<double?>(json['exam']),
      elective: serializer.fromJson<bool>(json['elective']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semesterId': serializer.toJson<int>(semesterId),
      'code': serializer.toJson<String>(code),
      'title': serializer.toJson<String>(title),
      'units': serializer.toJson<int>(units),
      'ca': serializer.toJson<double?>(ca),
      'exam': serializer.toJson<double?>(exam),
      'elective': serializer.toJson<bool>(elective),
    };
  }

  CourseRow copyWith(
          {int? id,
          int? semesterId,
          String? code,
          String? title,
          int? units,
          Value<double?> ca = const Value.absent(),
          Value<double?> exam = const Value.absent(),
          bool? elective}) =>
      CourseRow(
        id: id ?? this.id,
        semesterId: semesterId ?? this.semesterId,
        code: code ?? this.code,
        title: title ?? this.title,
        units: units ?? this.units,
        ca: ca.present ? ca.value : this.ca,
        exam: exam.present ? exam.value : this.exam,
        elective: elective ?? this.elective,
      );
  CourseRow copyWithCompanion(CourseRowsCompanion data) {
    return CourseRow(
      id: data.id.present ? data.id.value : this.id,
      semesterId:
          data.semesterId.present ? data.semesterId.value : this.semesterId,
      code: data.code.present ? data.code.value : this.code,
      title: data.title.present ? data.title.value : this.title,
      units: data.units.present ? data.units.value : this.units,
      ca: data.ca.present ? data.ca.value : this.ca,
      exam: data.exam.present ? data.exam.value : this.exam,
      elective: data.elective.present ? data.elective.value : this.elective,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseRow(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('title: $title, ')
          ..write('units: $units, ')
          ..write('ca: $ca, ')
          ..write('exam: $exam, ')
          ..write('elective: $elective')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, semesterId, code, title, units, ca, exam, elective);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseRow &&
          other.id == this.id &&
          other.semesterId == this.semesterId &&
          other.code == this.code &&
          other.title == this.title &&
          other.units == this.units &&
          other.ca == this.ca &&
          other.exam == this.exam &&
          other.elective == this.elective);
}

class CourseRowsCompanion extends UpdateCompanion<CourseRow> {
  final Value<int> id;
  final Value<int> semesterId;
  final Value<String> code;
  final Value<String> title;
  final Value<int> units;
  final Value<double?> ca;
  final Value<double?> exam;
  final Value<bool> elective;
  const CourseRowsCompanion({
    this.id = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.code = const Value.absent(),
    this.title = const Value.absent(),
    this.units = const Value.absent(),
    this.ca = const Value.absent(),
    this.exam = const Value.absent(),
    this.elective = const Value.absent(),
  });
  CourseRowsCompanion.insert({
    this.id = const Value.absent(),
    required int semesterId,
    required String code,
    required String title,
    required int units,
    this.ca = const Value.absent(),
    this.exam = const Value.absent(),
    this.elective = const Value.absent(),
  })  : semesterId = Value(semesterId),
        code = Value(code),
        title = Value(title),
        units = Value(units);
  static Insertable<CourseRow> custom({
    Expression<int>? id,
    Expression<int>? semesterId,
    Expression<String>? code,
    Expression<String>? title,
    Expression<int>? units,
    Expression<double>? ca,
    Expression<double>? exam,
    Expression<bool>? elective,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semesterId != null) 'semester_id': semesterId,
      if (code != null) 'code': code,
      if (title != null) 'title': title,
      if (units != null) 'units': units,
      if (ca != null) 'ca': ca,
      if (exam != null) 'exam': exam,
      if (elective != null) 'elective': elective,
    });
  }

  CourseRowsCompanion copyWith(
      {Value<int>? id,
      Value<int>? semesterId,
      Value<String>? code,
      Value<String>? title,
      Value<int>? units,
      Value<double?>? ca,
      Value<double?>? exam,
      Value<bool>? elective}) {
    return CourseRowsCompanion(
      id: id ?? this.id,
      semesterId: semesterId ?? this.semesterId,
      code: code ?? this.code,
      title: title ?? this.title,
      units: units ?? this.units,
      ca: ca ?? this.ca,
      exam: exam ?? this.exam,
      elective: elective ?? this.elective,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (units.present) {
      map['units'] = Variable<int>(units.value);
    }
    if (ca.present) {
      map['ca'] = Variable<double>(ca.value);
    }
    if (exam.present) {
      map['exam'] = Variable<double>(exam.value);
    }
    if (elective.present) {
      map['elective'] = Variable<bool>(elective.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseRowsCompanion(')
          ..write('id: $id, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('title: $title, ')
          ..write('units: $units, ')
          ..write('ca: $ca, ')
          ..write('exam: $exam, ')
          ..write('elective: $elective')
          ..write(')'))
        .toString();
  }
}

class $PrefsTable extends Prefs with TableInfo<$PrefsTable, Pref> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrefsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _policyMeta = const VerificationMeta('policy');
  @override
  late final GeneratedColumn<int> policy = GeneratedColumn<int>(
      'policy', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, policy];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prefs';
  @override
  VerificationContext validateIntegrity(Insertable<Pref> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('policy')) {
      context.handle(_policyMeta,
          policy.isAcceptableOrUnknown(data['policy']!, _policyMeta));
    } else if (isInserting) {
      context.missing(_policyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pref map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pref(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      policy: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}policy'])!,
    );
  }

  @override
  $PrefsTable createAlias(String alias) {
    return $PrefsTable(attachedDatabase, alias);
  }
}

class Pref extends DataClass implements Insertable<Pref> {
  final int id;
  final int policy;
  const Pref({required this.id, required this.policy});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['policy'] = Variable<int>(policy);
    return map;
  }

  PrefsCompanion toCompanion(bool nullToAbsent) {
    return PrefsCompanion(
      id: Value(id),
      policy: Value(policy),
    );
  }

  factory Pref.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pref(
      id: serializer.fromJson<int>(json['id']),
      policy: serializer.fromJson<int>(json['policy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'policy': serializer.toJson<int>(policy),
    };
  }

  Pref copyWith({int? id, int? policy}) => Pref(
        id: id ?? this.id,
        policy: policy ?? this.policy,
      );
  Pref copyWithCompanion(PrefsCompanion data) {
    return Pref(
      id: data.id.present ? data.id.value : this.id,
      policy: data.policy.present ? data.policy.value : this.policy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pref(')
          ..write('id: $id, ')
          ..write('policy: $policy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, policy);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pref && other.id == this.id && other.policy == this.policy);
}

class PrefsCompanion extends UpdateCompanion<Pref> {
  final Value<int> id;
  final Value<int> policy;
  const PrefsCompanion({
    this.id = const Value.absent(),
    this.policy = const Value.absent(),
  });
  PrefsCompanion.insert({
    this.id = const Value.absent(),
    required int policy,
  }) : policy = Value(policy);
  static Insertable<Pref> custom({
    Expression<int>? id,
    Expression<int>? policy,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (policy != null) 'policy': policy,
    });
  }

  PrefsCompanion copyWith({Value<int>? id, Value<int>? policy}) {
    return PrefsCompanion(
      id: id ?? this.id,
      policy: policy ?? this.policy,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (policy.present) {
      map['policy'] = Variable<int>(policy.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrefsCompanion(')
          ..write('id: $id, ')
          ..write('policy: $policy')
          ..write(')'))
        .toString();
  }
}

class $GradeRowsTable extends GradeRows
    with TableInfo<$GradeRowsTable, GradeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GradeRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _letterMeta = const VerificationMeta('letter');
  @override
  late final GeneratedColumn<String> letter = GeneratedColumn<String>(
      'letter', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _minScoreMeta =
      const VerificationMeta('minScore');
  @override
  late final GeneratedColumn<double> minScore = GeneratedColumn<double>(
      'min_score', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _pointsMeta = const VerificationMeta('points');
  @override
  late final GeneratedColumn<double> points = GeneratedColumn<double>(
      'points', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [letter, minScore, points];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grade_rows';
  @override
  VerificationContext validateIntegrity(Insertable<GradeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('letter')) {
      context.handle(_letterMeta,
          letter.isAcceptableOrUnknown(data['letter']!, _letterMeta));
    } else if (isInserting) {
      context.missing(_letterMeta);
    }
    if (data.containsKey('min_score')) {
      context.handle(_minScoreMeta,
          minScore.isAcceptableOrUnknown(data['min_score']!, _minScoreMeta));
    } else if (isInserting) {
      context.missing(_minScoreMeta);
    }
    if (data.containsKey('points')) {
      context.handle(_pointsMeta,
          points.isAcceptableOrUnknown(data['points']!, _pointsMeta));
    } else if (isInserting) {
      context.missing(_pointsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  GradeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GradeRow(
      letter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}letter'])!,
      minScore: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}min_score'])!,
      points: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}points'])!,
    );
  }

  @override
  $GradeRowsTable createAlias(String alias) {
    return $GradeRowsTable(attachedDatabase, alias);
  }
}

class GradeRow extends DataClass implements Insertable<GradeRow> {
  final String letter;
  final double minScore;
  final double points;
  const GradeRow(
      {required this.letter, required this.minScore, required this.points});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['letter'] = Variable<String>(letter);
    map['min_score'] = Variable<double>(minScore);
    map['points'] = Variable<double>(points);
    return map;
  }

  GradeRowsCompanion toCompanion(bool nullToAbsent) {
    return GradeRowsCompanion(
      letter: Value(letter),
      minScore: Value(minScore),
      points: Value(points),
    );
  }

  factory GradeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GradeRow(
      letter: serializer.fromJson<String>(json['letter']),
      minScore: serializer.fromJson<double>(json['minScore']),
      points: serializer.fromJson<double>(json['points']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'letter': serializer.toJson<String>(letter),
      'minScore': serializer.toJson<double>(minScore),
      'points': serializer.toJson<double>(points),
    };
  }

  GradeRow copyWith({String? letter, double? minScore, double? points}) =>
      GradeRow(
        letter: letter ?? this.letter,
        minScore: minScore ?? this.minScore,
        points: points ?? this.points,
      );
  GradeRow copyWithCompanion(GradeRowsCompanion data) {
    return GradeRow(
      letter: data.letter.present ? data.letter.value : this.letter,
      minScore: data.minScore.present ? data.minScore.value : this.minScore,
      points: data.points.present ? data.points.value : this.points,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GradeRow(')
          ..write('letter: $letter, ')
          ..write('minScore: $minScore, ')
          ..write('points: $points')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(letter, minScore, points);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradeRow &&
          other.letter == this.letter &&
          other.minScore == this.minScore &&
          other.points == this.points);
}

class GradeRowsCompanion extends UpdateCompanion<GradeRow> {
  final Value<String> letter;
  final Value<double> minScore;
  final Value<double> points;
  final Value<int> rowid;
  const GradeRowsCompanion({
    this.letter = const Value.absent(),
    this.minScore = const Value.absent(),
    this.points = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GradeRowsCompanion.insert({
    required String letter,
    required double minScore,
    required double points,
    this.rowid = const Value.absent(),
  })  : letter = Value(letter),
        minScore = Value(minScore),
        points = Value(points);
  static Insertable<GradeRow> custom({
    Expression<String>? letter,
    Expression<double>? minScore,
    Expression<double>? points,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (letter != null) 'letter': letter,
      if (minScore != null) 'min_score': minScore,
      if (points != null) 'points': points,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GradeRowsCompanion copyWith(
      {Value<String>? letter,
      Value<double>? minScore,
      Value<double>? points,
      Value<int>? rowid}) {
    return GradeRowsCompanion(
      letter: letter ?? this.letter,
      minScore: minScore ?? this.minScore,
      points: points ?? this.points,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (letter.present) {
      map['letter'] = Variable<String>(letter.value);
    }
    if (minScore.present) {
      map['min_score'] = Variable<double>(minScore.value);
    }
    if (points.present) {
      map['points'] = Variable<double>(points.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GradeRowsCompanion(')
          ..write('letter: $letter, ')
          ..write('minScore: $minScore, ')
          ..write('points: $points, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanRowsTable extends PlanRows with TableInfo<$PlanRowsTable, PlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _termMeta = const VerificationMeta('term');
  @override
  late final GeneratedColumn<int> term = GeneratedColumn<int>(
      'term', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitsMeta = const VerificationMeta('units');
  @override
  late final GeneratedColumn<int> units = GeneratedColumn<int>(
      'units', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _letterMeta = const VerificationMeta('letter');
  @override
  late final GeneratedColumn<String> letter = GeneratedColumn<String>(
      'letter', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [term, code, units, letter];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_rows';
  @override
  VerificationContext validateIntegrity(Insertable<PlanRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('term')) {
      context.handle(
          _termMeta, term.isAcceptableOrUnknown(data['term']!, _termMeta));
    } else if (isInserting) {
      context.missing(_termMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('units')) {
      context.handle(
          _unitsMeta, units.isAcceptableOrUnknown(data['units']!, _unitsMeta));
    } else if (isInserting) {
      context.missing(_unitsMeta);
    }
    if (data.containsKey('letter')) {
      context.handle(_letterMeta,
          letter.isAcceptableOrUnknown(data['letter']!, _letterMeta));
    } else if (isInserting) {
      context.missing(_letterMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanRow(
      term: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}term'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      units: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}units'])!,
      letter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}letter'])!,
    );
  }

  @override
  $PlanRowsTable createAlias(String alias) {
    return $PlanRowsTable(attachedDatabase, alias);
  }
}

class PlanRow extends DataClass implements Insertable<PlanRow> {
  final int term;
  final String code;
  final int units;
  final String letter;
  const PlanRow(
      {required this.term,
      required this.code,
      required this.units,
      required this.letter});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['term'] = Variable<int>(term);
    map['code'] = Variable<String>(code);
    map['units'] = Variable<int>(units);
    map['letter'] = Variable<String>(letter);
    return map;
  }

  PlanRowsCompanion toCompanion(bool nullToAbsent) {
    return PlanRowsCompanion(
      term: Value(term),
      code: Value(code),
      units: Value(units),
      letter: Value(letter),
    );
  }

  factory PlanRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanRow(
      term: serializer.fromJson<int>(json['term']),
      code: serializer.fromJson<String>(json['code']),
      units: serializer.fromJson<int>(json['units']),
      letter: serializer.fromJson<String>(json['letter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'term': serializer.toJson<int>(term),
      'code': serializer.toJson<String>(code),
      'units': serializer.toJson<int>(units),
      'letter': serializer.toJson<String>(letter),
    };
  }

  PlanRow copyWith({int? term, String? code, int? units, String? letter}) =>
      PlanRow(
        term: term ?? this.term,
        code: code ?? this.code,
        units: units ?? this.units,
        letter: letter ?? this.letter,
      );
  PlanRow copyWithCompanion(PlanRowsCompanion data) {
    return PlanRow(
      term: data.term.present ? data.term.value : this.term,
      code: data.code.present ? data.code.value : this.code,
      units: data.units.present ? data.units.value : this.units,
      letter: data.letter.present ? data.letter.value : this.letter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanRow(')
          ..write('term: $term, ')
          ..write('code: $code, ')
          ..write('units: $units, ')
          ..write('letter: $letter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(term, code, units, letter);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanRow &&
          other.term == this.term &&
          other.code == this.code &&
          other.units == this.units &&
          other.letter == this.letter);
}

class PlanRowsCompanion extends UpdateCompanion<PlanRow> {
  final Value<int> term;
  final Value<String> code;
  final Value<int> units;
  final Value<String> letter;
  final Value<int> rowid;
  const PlanRowsCompanion({
    this.term = const Value.absent(),
    this.code = const Value.absent(),
    this.units = const Value.absent(),
    this.letter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanRowsCompanion.insert({
    required int term,
    required String code,
    required int units,
    required String letter,
    this.rowid = const Value.absent(),
  })  : term = Value(term),
        code = Value(code),
        units = Value(units),
        letter = Value(letter);
  static Insertable<PlanRow> custom({
    Expression<int>? term,
    Expression<String>? code,
    Expression<int>? units,
    Expression<String>? letter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (term != null) 'term': term,
      if (code != null) 'code': code,
      if (units != null) 'units': units,
      if (letter != null) 'letter': letter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanRowsCompanion copyWith(
      {Value<int>? term,
      Value<String>? code,
      Value<int>? units,
      Value<String>? letter,
      Value<int>? rowid}) {
    return PlanRowsCompanion(
      term: term ?? this.term,
      code: code ?? this.code,
      units: units ?? this.units,
      letter: letter ?? this.letter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (term.present) {
      map['term'] = Variable<int>(term.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (units.present) {
      map['units'] = Variable<int>(units.value);
    }
    if (letter.present) {
      map['letter'] = Variable<String>(letter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanRowsCompanion(')
          ..write('term: $term, ')
          ..write('code: $code, ')
          ..write('units: $units, ')
          ..write('letter: $letter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TargetRowsTable extends TargetRows
    with TableInfo<$TargetRowsTable, TargetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TargetRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<double> target = GeneratedColumn<double>(
      'target', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [target];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'target_rows';
  @override
  VerificationContext validateIntegrity(Insertable<TargetRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('target')) {
      context.handle(_targetMeta,
          target.isAcceptableOrUnknown(data['target']!, _targetMeta));
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  TargetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TargetRow(
      target: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}target'])!,
    );
  }

  @override
  $TargetRowsTable createAlias(String alias) {
    return $TargetRowsTable(attachedDatabase, alias);
  }
}

class TargetRow extends DataClass implements Insertable<TargetRow> {
  final double target;
  const TargetRow({required this.target});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['target'] = Variable<double>(target);
    return map;
  }

  TargetRowsCompanion toCompanion(bool nullToAbsent) {
    return TargetRowsCompanion(
      target: Value(target),
    );
  }

  factory TargetRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TargetRow(
      target: serializer.fromJson<double>(json['target']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'target': serializer.toJson<double>(target),
    };
  }

  TargetRow copyWith({double? target}) => TargetRow(
        target: target ?? this.target,
      );
  TargetRow copyWithCompanion(TargetRowsCompanion data) {
    return TargetRow(
      target: data.target.present ? data.target.value : this.target,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TargetRow(')
          ..write('target: $target')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => target.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TargetRow && other.target == this.target);
}

class TargetRowsCompanion extends UpdateCompanion<TargetRow> {
  final Value<double> target;
  final Value<int> rowid;
  const TargetRowsCompanion({
    this.target = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TargetRowsCompanion.insert({
    required double target,
    this.rowid = const Value.absent(),
  }) : target = Value(target);
  static Insertable<TargetRow> custom({
    Expression<double>? target,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (target != null) 'target': target,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TargetRowsCompanion copyWith({Value<double>? target, Value<int>? rowid}) {
    return TargetRowsCompanion(
      target: target ?? this.target,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (target.present) {
      map['target'] = Variable<double>(target.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TargetRowsCompanion(')
          ..write('target: $target, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskRowsTable extends TaskRows with TableInfo<$TaskRowsTable, TaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  @override
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
      'course', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
      'due', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
      'done', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("done" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [title, course, due, priority, done];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_rows';
  @override
  VerificationContext validateIntegrity(Insertable<TaskRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('course')) {
      context.handle(_courseMeta,
          course.isAcceptableOrUnknown(data['course']!, _courseMeta));
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('due')) {
      context.handle(
          _dueMeta, due.isAcceptableOrUnknown(data['due']!, _dueMeta));
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('done')) {
      context.handle(
          _doneMeta, done.isAcceptableOrUnknown(data['done']!, _doneMeta));
    } else if (isInserting) {
      context.missing(_doneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  TaskRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskRow(
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      course: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}course'])!,
      due: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      done: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}done'])!,
    );
  }

  @override
  $TaskRowsTable createAlias(String alias) {
    return $TaskRowsTable(attachedDatabase, alias);
  }
}

class TaskRow extends DataClass implements Insertable<TaskRow> {
  final String title;
  final String course;
  final DateTime due;
  final int priority;
  final bool done;
  const TaskRow(
      {required this.title,
      required this.course,
      required this.due,
      required this.priority,
      required this.done});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['title'] = Variable<String>(title);
    map['course'] = Variable<String>(course);
    map['due'] = Variable<DateTime>(due);
    map['priority'] = Variable<int>(priority);
    map['done'] = Variable<bool>(done);
    return map;
  }

  TaskRowsCompanion toCompanion(bool nullToAbsent) {
    return TaskRowsCompanion(
      title: Value(title),
      course: Value(course),
      due: Value(due),
      priority: Value(priority),
      done: Value(done),
    );
  }

  factory TaskRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskRow(
      title: serializer.fromJson<String>(json['title']),
      course: serializer.fromJson<String>(json['course']),
      due: serializer.fromJson<DateTime>(json['due']),
      priority: serializer.fromJson<int>(json['priority']),
      done: serializer.fromJson<bool>(json['done']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'title': serializer.toJson<String>(title),
      'course': serializer.toJson<String>(course),
      'due': serializer.toJson<DateTime>(due),
      'priority': serializer.toJson<int>(priority),
      'done': serializer.toJson<bool>(done),
    };
  }

  TaskRow copyWith(
          {String? title,
          String? course,
          DateTime? due,
          int? priority,
          bool? done}) =>
      TaskRow(
        title: title ?? this.title,
        course: course ?? this.course,
        due: due ?? this.due,
        priority: priority ?? this.priority,
        done: done ?? this.done,
      );
  TaskRow copyWithCompanion(TaskRowsCompanion data) {
    return TaskRow(
      title: data.title.present ? data.title.value : this.title,
      course: data.course.present ? data.course.value : this.course,
      due: data.due.present ? data.due.value : this.due,
      priority: data.priority.present ? data.priority.value : this.priority,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskRow(')
          ..write('title: $title, ')
          ..write('course: $course, ')
          ..write('due: $due, ')
          ..write('priority: $priority, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(title, course, due, priority, done);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskRow &&
          other.title == this.title &&
          other.course == this.course &&
          other.due == this.due &&
          other.priority == this.priority &&
          other.done == this.done);
}

class TaskRowsCompanion extends UpdateCompanion<TaskRow> {
  final Value<String> title;
  final Value<String> course;
  final Value<DateTime> due;
  final Value<int> priority;
  final Value<bool> done;
  final Value<int> rowid;
  const TaskRowsCompanion({
    this.title = const Value.absent(),
    this.course = const Value.absent(),
    this.due = const Value.absent(),
    this.priority = const Value.absent(),
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskRowsCompanion.insert({
    required String title,
    required String course,
    required DateTime due,
    required int priority,
    required bool done,
    this.rowid = const Value.absent(),
  })  : title = Value(title),
        course = Value(course),
        due = Value(due),
        priority = Value(priority),
        done = Value(done);
  static Insertable<TaskRow> custom({
    Expression<String>? title,
    Expression<String>? course,
    Expression<DateTime>? due,
    Expression<int>? priority,
    Expression<bool>? done,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (title != null) 'title': title,
      if (course != null) 'course': course,
      if (due != null) 'due': due,
      if (priority != null) 'priority': priority,
      if (done != null) 'done': done,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskRowsCompanion copyWith(
      {Value<String>? title,
      Value<String>? course,
      Value<DateTime>? due,
      Value<int>? priority,
      Value<bool>? done,
      Value<int>? rowid}) {
    return TaskRowsCompanion(
      title: title ?? this.title,
      course: course ?? this.course,
      due: due ?? this.due,
      priority: priority ?? this.priority,
      done: done ?? this.done,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskRowsCompanion(')
          ..write('title: $title, ')
          ..write('course: $course, ')
          ..write('due: $due, ')
          ..write('priority: $priority, ')
          ..write('done: $done, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SemesterRowsTable semesterRows = $SemesterRowsTable(this);
  late final $CourseRowsTable courseRows = $CourseRowsTable(this);
  late final $PrefsTable prefs = $PrefsTable(this);
  late final $GradeRowsTable gradeRows = $GradeRowsTable(this);
  late final $PlanRowsTable planRows = $PlanRowsTable(this);
  late final $TargetRowsTable targetRows = $TargetRowsTable(this);
  late final $TaskRowsTable taskRows = $TaskRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        semesterRows,
        courseRows,
        prefs,
        gradeRows,
        planRows,
        targetRows,
        taskRows
      ];
}

typedef $$SemesterRowsTableCreateCompanionBuilder = SemesterRowsCompanion
    Function({
  Value<int> id,
  required String name,
});
typedef $$SemesterRowsTableUpdateCompanionBuilder = SemesterRowsCompanion
    Function({
  Value<int> id,
  Value<String> name,
});

class $$SemesterRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));
}

class $$SemesterRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$SemesterRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SemesterRowsTable> {
  $$SemesterRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$SemesterRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SemesterRowsTable,
    SemesterRow,
    $$SemesterRowsTableFilterComposer,
    $$SemesterRowsTableOrderingComposer,
    $$SemesterRowsTableAnnotationComposer,
    $$SemesterRowsTableCreateCompanionBuilder,
    $$SemesterRowsTableUpdateCompanionBuilder,
    (
      SemesterRow,
      BaseReferences<_$AppDatabase, $SemesterRowsTable, SemesterRow>
    ),
    SemesterRow,
    PrefetchHooks Function()> {
  $$SemesterRowsTableTableManager(_$AppDatabase db, $SemesterRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SemesterRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SemesterRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SemesterRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              SemesterRowsCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) =>
              SemesterRowsCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SemesterRowsTable, SemesterRow>(table),
                    BaseReferences<_$AppDatabase, $SemesterRowsTable,
                        SemesterRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SemesterRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SemesterRowsTable,
    SemesterRow,
    $$SemesterRowsTableFilterComposer,
    $$SemesterRowsTableOrderingComposer,
    $$SemesterRowsTableAnnotationComposer,
    $$SemesterRowsTableCreateCompanionBuilder,
    $$SemesterRowsTableUpdateCompanionBuilder,
    (
      SemesterRow,
      BaseReferences<_$AppDatabase, $SemesterRowsTable, SemesterRow>
    ),
    SemesterRow,
    PrefetchHooks Function()>;
typedef $$CourseRowsTableCreateCompanionBuilder = CourseRowsCompanion Function({
  Value<int> id,
  required int semesterId,
  required String code,
  required String title,
  required int units,
  Value<double?> ca,
  Value<double?> exam,
  Value<bool> elective,
});
typedef $$CourseRowsTableUpdateCompanionBuilder = CourseRowsCompanion Function({
  Value<int> id,
  Value<int> semesterId,
  Value<String> code,
  Value<String> title,
  Value<int> units,
  Value<double?> ca,
  Value<double?> exam,
  Value<bool> elective,
});

class $$CourseRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get semesterId => $composableBuilder(
      column: $table.semesterId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ca => $composableBuilder(
      column: $table.ca, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get exam => $composableBuilder(
      column: $table.exam, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get elective => $composableBuilder(
      column: $table.elective, builder: (column) => ColumnFilters(column));
}

class $$CourseRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get semesterId => $composableBuilder(
      column: $table.semesterId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ca => $composableBuilder(
      column: $table.ca, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get exam => $composableBuilder(
      column: $table.exam, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get elective => $composableBuilder(
      column: $table.elective, builder: (column) => ColumnOrderings(column));
}

class $$CourseRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseRowsTable> {
  $$CourseRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semesterId => $composableBuilder(
      column: $table.semesterId, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get units =>
      $composableBuilder(column: $table.units, builder: (column) => column);

  GeneratedColumn<double> get ca =>
      $composableBuilder(column: $table.ca, builder: (column) => column);

  GeneratedColumn<double> get exam =>
      $composableBuilder(column: $table.exam, builder: (column) => column);

  GeneratedColumn<bool> get elective =>
      $composableBuilder(column: $table.elective, builder: (column) => column);
}

class $$CourseRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CourseRowsTable,
    CourseRow,
    $$CourseRowsTableFilterComposer,
    $$CourseRowsTableOrderingComposer,
    $$CourseRowsTableAnnotationComposer,
    $$CourseRowsTableCreateCompanionBuilder,
    $$CourseRowsTableUpdateCompanionBuilder,
    (CourseRow, BaseReferences<_$AppDatabase, $CourseRowsTable, CourseRow>),
    CourseRow,
    PrefetchHooks Function()> {
  $$CourseRowsTableTableManager(_$AppDatabase db, $CourseRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> semesterId = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int> units = const Value.absent(),
            Value<double?> ca = const Value.absent(),
            Value<double?> exam = const Value.absent(),
            Value<bool> elective = const Value.absent(),
          }) =>
              CourseRowsCompanion(
            id: id,
            semesterId: semesterId,
            code: code,
            title: title,
            units: units,
            ca: ca,
            exam: exam,
            elective: elective,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int semesterId,
            required String code,
            required String title,
            required int units,
            Value<double?> ca = const Value.absent(),
            Value<double?> exam = const Value.absent(),
            Value<bool> elective = const Value.absent(),
          }) =>
              CourseRowsCompanion.insert(
            id: id,
            semesterId: semesterId,
            code: code,
            title: title,
            units: units,
            ca: ca,
            exam: exam,
            elective: elective,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CourseRowsTable, CourseRow>(table),
                    BaseReferences<_$AppDatabase, $CourseRowsTable, CourseRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CourseRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CourseRowsTable,
    CourseRow,
    $$CourseRowsTableFilterComposer,
    $$CourseRowsTableOrderingComposer,
    $$CourseRowsTableAnnotationComposer,
    $$CourseRowsTableCreateCompanionBuilder,
    $$CourseRowsTableUpdateCompanionBuilder,
    (CourseRow, BaseReferences<_$AppDatabase, $CourseRowsTable, CourseRow>),
    CourseRow,
    PrefetchHooks Function()>;
typedef $$PrefsTableCreateCompanionBuilder = PrefsCompanion Function({
  Value<int> id,
  required int policy,
});
typedef $$PrefsTableUpdateCompanionBuilder = PrefsCompanion Function({
  Value<int> id,
  Value<int> policy,
});

class $$PrefsTableFilterComposer extends Composer<_$AppDatabase, $PrefsTable> {
  $$PrefsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get policy => $composableBuilder(
      column: $table.policy, builder: (column) => ColumnFilters(column));
}

class $$PrefsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrefsTable> {
  $$PrefsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get policy => $composableBuilder(
      column: $table.policy, builder: (column) => ColumnOrderings(column));
}

class $$PrefsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrefsTable> {
  $$PrefsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get policy =>
      $composableBuilder(column: $table.policy, builder: (column) => column);
}

class $$PrefsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PrefsTable,
    Pref,
    $$PrefsTableFilterComposer,
    $$PrefsTableOrderingComposer,
    $$PrefsTableAnnotationComposer,
    $$PrefsTableCreateCompanionBuilder,
    $$PrefsTableUpdateCompanionBuilder,
    (Pref, BaseReferences<_$AppDatabase, $PrefsTable, Pref>),
    Pref,
    PrefetchHooks Function()> {
  $$PrefsTableTableManager(_$AppDatabase db, $PrefsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrefsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrefsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrefsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> policy = const Value.absent(),
          }) =>
              PrefsCompanion(
            id: id,
            policy: policy,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int policy,
          }) =>
              PrefsCompanion.insert(
            id: id,
            policy: policy,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PrefsTable, Pref>(table),
                    BaseReferences<_$AppDatabase, $PrefsTable, Pref>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PrefsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PrefsTable,
    Pref,
    $$PrefsTableFilterComposer,
    $$PrefsTableOrderingComposer,
    $$PrefsTableAnnotationComposer,
    $$PrefsTableCreateCompanionBuilder,
    $$PrefsTableUpdateCompanionBuilder,
    (Pref, BaseReferences<_$AppDatabase, $PrefsTable, Pref>),
    Pref,
    PrefetchHooks Function()>;
typedef $$GradeRowsTableCreateCompanionBuilder = GradeRowsCompanion Function({
  required String letter,
  required double minScore,
  required double points,
  Value<int> rowid,
});
typedef $$GradeRowsTableUpdateCompanionBuilder = GradeRowsCompanion Function({
  Value<String> letter,
  Value<double> minScore,
  Value<double> points,
  Value<int> rowid,
});

class $$GradeRowsTableFilterComposer
    extends Composer<_$AppDatabase, $GradeRowsTable> {
  $$GradeRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get letter => $composableBuilder(
      column: $table.letter, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get minScore => $composableBuilder(
      column: $table.minScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get points => $composableBuilder(
      column: $table.points, builder: (column) => ColumnFilters(column));
}

class $$GradeRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $GradeRowsTable> {
  $$GradeRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get letter => $composableBuilder(
      column: $table.letter, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get minScore => $composableBuilder(
      column: $table.minScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get points => $composableBuilder(
      column: $table.points, builder: (column) => ColumnOrderings(column));
}

class $$GradeRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GradeRowsTable> {
  $$GradeRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get letter =>
      $composableBuilder(column: $table.letter, builder: (column) => column);

  GeneratedColumn<double> get minScore =>
      $composableBuilder(column: $table.minScore, builder: (column) => column);

  GeneratedColumn<double> get points =>
      $composableBuilder(column: $table.points, builder: (column) => column);
}

class $$GradeRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GradeRowsTable,
    GradeRow,
    $$GradeRowsTableFilterComposer,
    $$GradeRowsTableOrderingComposer,
    $$GradeRowsTableAnnotationComposer,
    $$GradeRowsTableCreateCompanionBuilder,
    $$GradeRowsTableUpdateCompanionBuilder,
    (GradeRow, BaseReferences<_$AppDatabase, $GradeRowsTable, GradeRow>),
    GradeRow,
    PrefetchHooks Function()> {
  $$GradeRowsTableTableManager(_$AppDatabase db, $GradeRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GradeRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GradeRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GradeRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> letter = const Value.absent(),
            Value<double> minScore = const Value.absent(),
            Value<double> points = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GradeRowsCompanion(
            letter: letter,
            minScore: minScore,
            points: points,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String letter,
            required double minScore,
            required double points,
            Value<int> rowid = const Value.absent(),
          }) =>
              GradeRowsCompanion.insert(
            letter: letter,
            minScore: minScore,
            points: points,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$GradeRowsTable, GradeRow>(table),
                    BaseReferences<_$AppDatabase, $GradeRowsTable, GradeRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GradeRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GradeRowsTable,
    GradeRow,
    $$GradeRowsTableFilterComposer,
    $$GradeRowsTableOrderingComposer,
    $$GradeRowsTableAnnotationComposer,
    $$GradeRowsTableCreateCompanionBuilder,
    $$GradeRowsTableUpdateCompanionBuilder,
    (GradeRow, BaseReferences<_$AppDatabase, $GradeRowsTable, GradeRow>),
    GradeRow,
    PrefetchHooks Function()>;
typedef $$PlanRowsTableCreateCompanionBuilder = PlanRowsCompanion Function({
  required int term,
  required String code,
  required int units,
  required String letter,
  Value<int> rowid,
});
typedef $$PlanRowsTableUpdateCompanionBuilder = PlanRowsCompanion Function({
  Value<int> term,
  Value<String> code,
  Value<int> units,
  Value<String> letter,
  Value<int> rowid,
});

class $$PlanRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PlanRowsTable> {
  $$PlanRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get term => $composableBuilder(
      column: $table.term, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get letter => $composableBuilder(
      column: $table.letter, builder: (column) => ColumnFilters(column));
}

class $$PlanRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanRowsTable> {
  $$PlanRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get term => $composableBuilder(
      column: $table.term, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get units => $composableBuilder(
      column: $table.units, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get letter => $composableBuilder(
      column: $table.letter, builder: (column) => ColumnOrderings(column));
}

class $$PlanRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanRowsTable> {
  $$PlanRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get term =>
      $composableBuilder(column: $table.term, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get units =>
      $composableBuilder(column: $table.units, builder: (column) => column);

  GeneratedColumn<String> get letter =>
      $composableBuilder(column: $table.letter, builder: (column) => column);
}

class $$PlanRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlanRowsTable,
    PlanRow,
    $$PlanRowsTableFilterComposer,
    $$PlanRowsTableOrderingComposer,
    $$PlanRowsTableAnnotationComposer,
    $$PlanRowsTableCreateCompanionBuilder,
    $$PlanRowsTableUpdateCompanionBuilder,
    (PlanRow, BaseReferences<_$AppDatabase, $PlanRowsTable, PlanRow>),
    PlanRow,
    PrefetchHooks Function()> {
  $$PlanRowsTableTableManager(_$AppDatabase db, $PlanRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> term = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<int> units = const Value.absent(),
            Value<String> letter = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlanRowsCompanion(
            term: term,
            code: code,
            units: units,
            letter: letter,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int term,
            required String code,
            required int units,
            required String letter,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlanRowsCompanion.insert(
            term: term,
            code: code,
            units: units,
            letter: letter,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PlanRowsTable, PlanRow>(table),
                    BaseReferences<_$AppDatabase, $PlanRowsTable, PlanRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlanRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlanRowsTable,
    PlanRow,
    $$PlanRowsTableFilterComposer,
    $$PlanRowsTableOrderingComposer,
    $$PlanRowsTableAnnotationComposer,
    $$PlanRowsTableCreateCompanionBuilder,
    $$PlanRowsTableUpdateCompanionBuilder,
    (PlanRow, BaseReferences<_$AppDatabase, $PlanRowsTable, PlanRow>),
    PlanRow,
    PrefetchHooks Function()>;
typedef $$TargetRowsTableCreateCompanionBuilder = TargetRowsCompanion Function({
  required double target,
  Value<int> rowid,
});
typedef $$TargetRowsTableUpdateCompanionBuilder = TargetRowsCompanion Function({
  Value<double> target,
  Value<int> rowid,
});

class $$TargetRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TargetRowsTable> {
  $$TargetRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnFilters(column));
}

class $$TargetRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TargetRowsTable> {
  $$TargetRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnOrderings(column));
}

class $$TargetRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TargetRowsTable> {
  $$TargetRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);
}

class $$TargetRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TargetRowsTable,
    TargetRow,
    $$TargetRowsTableFilterComposer,
    $$TargetRowsTableOrderingComposer,
    $$TargetRowsTableAnnotationComposer,
    $$TargetRowsTableCreateCompanionBuilder,
    $$TargetRowsTableUpdateCompanionBuilder,
    (TargetRow, BaseReferences<_$AppDatabase, $TargetRowsTable, TargetRow>),
    TargetRow,
    PrefetchHooks Function()> {
  $$TargetRowsTableTableManager(_$AppDatabase db, $TargetRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TargetRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TargetRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TargetRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<double> target = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TargetRowsCompanion(
            target: target,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required double target,
            Value<int> rowid = const Value.absent(),
          }) =>
              TargetRowsCompanion.insert(
            target: target,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$TargetRowsTable, TargetRow>(table),
                    BaseReferences<_$AppDatabase, $TargetRowsTable, TargetRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TargetRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TargetRowsTable,
    TargetRow,
    $$TargetRowsTableFilterComposer,
    $$TargetRowsTableOrderingComposer,
    $$TargetRowsTableAnnotationComposer,
    $$TargetRowsTableCreateCompanionBuilder,
    $$TargetRowsTableUpdateCompanionBuilder,
    (TargetRow, BaseReferences<_$AppDatabase, $TargetRowsTable, TargetRow>),
    TargetRow,
    PrefetchHooks Function()>;
typedef $$TaskRowsTableCreateCompanionBuilder = TaskRowsCompanion Function({
  required String title,
  required String course,
  required DateTime due,
  required int priority,
  required bool done,
  Value<int> rowid,
});
typedef $$TaskRowsTableUpdateCompanionBuilder = TaskRowsCompanion Function({
  Value<String> title,
  Value<String> course,
  Value<DateTime> due,
  Value<int> priority,
  Value<bool> done,
  Value<int> rowid,
});

class $$TaskRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get course => $composableBuilder(
      column: $table.course, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get due => $composableBuilder(
      column: $table.due, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnFilters(column));
}

class $$TaskRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get course => $composableBuilder(
      column: $table.course, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get due => $composableBuilder(
      column: $table.due, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get done => $composableBuilder(
      column: $table.done, builder: (column) => ColumnOrderings(column));
}

class $$TaskRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskRowsTable> {
  $$TaskRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);
}

class $$TaskRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TaskRowsTable,
    TaskRow,
    $$TaskRowsTableFilterComposer,
    $$TaskRowsTableOrderingComposer,
    $$TaskRowsTableAnnotationComposer,
    $$TaskRowsTableCreateCompanionBuilder,
    $$TaskRowsTableUpdateCompanionBuilder,
    (TaskRow, BaseReferences<_$AppDatabase, $TaskRowsTable, TaskRow>),
    TaskRow,
    PrefetchHooks Function()> {
  $$TaskRowsTableTableManager(_$AppDatabase db, $TaskRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> title = const Value.absent(),
            Value<String> course = const Value.absent(),
            Value<DateTime> due = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<bool> done = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TaskRowsCompanion(
            title: title,
            course: course,
            due: due,
            priority: priority,
            done: done,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String title,
            required String course,
            required DateTime due,
            required int priority,
            required bool done,
            Value<int> rowid = const Value.absent(),
          }) =>
              TaskRowsCompanion.insert(
            title: title,
            course: course,
            due: due,
            priority: priority,
            done: done,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$TaskRowsTable, TaskRow>(table),
                    BaseReferences<_$AppDatabase, $TaskRowsTable, TaskRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TaskRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TaskRowsTable,
    TaskRow,
    $$TaskRowsTableFilterComposer,
    $$TaskRowsTableOrderingComposer,
    $$TaskRowsTableAnnotationComposer,
    $$TaskRowsTableCreateCompanionBuilder,
    $$TaskRowsTableUpdateCompanionBuilder,
    (TaskRow, BaseReferences<_$AppDatabase, $TaskRowsTable, TaskRow>),
    TaskRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SemesterRowsTableTableManager get semesterRows =>
      $$SemesterRowsTableTableManager(_db, _db.semesterRows);
  $$CourseRowsTableTableManager get courseRows =>
      $$CourseRowsTableTableManager(_db, _db.courseRows);
  $$PrefsTableTableManager get prefs =>
      $$PrefsTableTableManager(_db, _db.prefs);
  $$GradeRowsTableTableManager get gradeRows =>
      $$GradeRowsTableTableManager(_db, _db.gradeRows);
  $$PlanRowsTableTableManager get planRows =>
      $$PlanRowsTableTableManager(_db, _db.planRows);
  $$TargetRowsTableTableManager get targetRows =>
      $$TargetRowsTableTableManager(_db, _db.targetRows);
  $$TaskRowsTableTableManager get taskRows =>
      $$TaskRowsTableTableManager(_db, _db.taskRows);
}
