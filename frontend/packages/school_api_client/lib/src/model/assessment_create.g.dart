// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assessment_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssessmentCreateAssessmentTypeEnum
    _$assessmentCreateAssessmentTypeEnum_QUIZ =
    const AssessmentCreateAssessmentTypeEnum._('QUIZ');
const AssessmentCreateAssessmentTypeEnum
    _$assessmentCreateAssessmentTypeEnum_UNIT_TEST =
    const AssessmentCreateAssessmentTypeEnum._('UNIT_TEST');
const AssessmentCreateAssessmentTypeEnum
    _$assessmentCreateAssessmentTypeEnum_EXAM =
    const AssessmentCreateAssessmentTypeEnum._('EXAM');
const AssessmentCreateAssessmentTypeEnum
    _$assessmentCreateAssessmentTypeEnum_PRACTICE =
    const AssessmentCreateAssessmentTypeEnum._('PRACTICE');

AssessmentCreateAssessmentTypeEnum _$assessmentCreateAssessmentTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'QUIZ':
      return _$assessmentCreateAssessmentTypeEnum_QUIZ;
    case 'UNIT_TEST':
      return _$assessmentCreateAssessmentTypeEnum_UNIT_TEST;
    case 'EXAM':
      return _$assessmentCreateAssessmentTypeEnum_EXAM;
    case 'PRACTICE':
      return _$assessmentCreateAssessmentTypeEnum_PRACTICE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssessmentCreateAssessmentTypeEnum>
    _$assessmentCreateAssessmentTypeEnumValues = BuiltSet<
        AssessmentCreateAssessmentTypeEnum>(const <AssessmentCreateAssessmentTypeEnum>[
  _$assessmentCreateAssessmentTypeEnum_QUIZ,
  _$assessmentCreateAssessmentTypeEnum_UNIT_TEST,
  _$assessmentCreateAssessmentTypeEnum_EXAM,
  _$assessmentCreateAssessmentTypeEnum_PRACTICE,
]);

Serializer<AssessmentCreateAssessmentTypeEnum>
    _$assessmentCreateAssessmentTypeEnumSerializer =
    _$AssessmentCreateAssessmentTypeEnumSerializer();

class _$AssessmentCreateAssessmentTypeEnumSerializer
    implements PrimitiveSerializer<AssessmentCreateAssessmentTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'QUIZ': 'QUIZ',
    'UNIT_TEST': 'UNIT_TEST',
    'EXAM': 'EXAM',
    'PRACTICE': 'PRACTICE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'QUIZ': 'QUIZ',
    'UNIT_TEST': 'UNIT_TEST',
    'EXAM': 'EXAM',
    'PRACTICE': 'PRACTICE',
  };

  @override
  final Iterable<Type> types = const <Type>[AssessmentCreateAssessmentTypeEnum];
  @override
  final String wireName = 'AssessmentCreateAssessmentTypeEnum';

  @override
  Object serialize(
          Serializers serializers, AssessmentCreateAssessmentTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AssessmentCreateAssessmentTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AssessmentCreateAssessmentTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

abstract class AssessmentCreateBuilder {
  void replace(AssessmentCreate other);
  void update(void Function(AssessmentCreateBuilder) updates);
  String? get teachingAssignmentId;
  set teachingAssignmentId(String? teachingAssignmentId);

  String? get title;
  set title(String? title);

  String? get instructions;
  set instructions(String? instructions);

  AssessmentCreateAssessmentTypeEnum? get assessmentType;
  set assessmentType(AssessmentCreateAssessmentTypeEnum? assessmentType);

  DateTime? get startsAt;
  set startsAt(DateTime? startsAt);

  DateTime? get endsAt;
  set endsAt(DateTime? endsAt);

  int? get durationMinutes;
  set durationMinutes(int? durationMinutes);

  num? get totalMarks;
  set totalMarks(num? totalMarks);

  ListBuilder<String> get questionIds;
  set questionIds(ListBuilder<String>? questionIds);
}

class _$$AssessmentCreate extends $AssessmentCreate {
  @override
  final String teachingAssignmentId;
  @override
  final String title;
  @override
  final String? instructions;
  @override
  final AssessmentCreateAssessmentTypeEnum? assessmentType;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  final int? durationMinutes;
  @override
  final num totalMarks;
  @override
  final BuiltList<String> questionIds;

  factory _$$AssessmentCreate(
          [void Function($AssessmentCreateBuilder)? updates]) =>
      ($AssessmentCreateBuilder()..update(updates))._build();

  _$$AssessmentCreate._(
      {required this.teachingAssignmentId,
      required this.title,
      this.instructions,
      this.assessmentType,
      this.startsAt,
      this.endsAt,
      this.durationMinutes,
      required this.totalMarks,
      required this.questionIds})
      : super._();
  @override
  $AssessmentCreate rebuild(void Function($AssessmentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $AssessmentCreateBuilder toBuilder() =>
      $AssessmentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $AssessmentCreate &&
        teachingAssignmentId == other.teachingAssignmentId &&
        title == other.title &&
        instructions == other.instructions &&
        assessmentType == other.assessmentType &&
        startsAt == other.startsAt &&
        endsAt == other.endsAt &&
        durationMinutes == other.durationMinutes &&
        totalMarks == other.totalMarks &&
        questionIds == other.questionIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, teachingAssignmentId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, instructions.hashCode);
    _$hash = $jc(_$hash, assessmentType.hashCode);
    _$hash = $jc(_$hash, startsAt.hashCode);
    _$hash = $jc(_$hash, endsAt.hashCode);
    _$hash = $jc(_$hash, durationMinutes.hashCode);
    _$hash = $jc(_$hash, totalMarks.hashCode);
    _$hash = $jc(_$hash, questionIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$AssessmentCreate')
          ..add('teachingAssignmentId', teachingAssignmentId)
          ..add('title', title)
          ..add('instructions', instructions)
          ..add('assessmentType', assessmentType)
          ..add('startsAt', startsAt)
          ..add('endsAt', endsAt)
          ..add('durationMinutes', durationMinutes)
          ..add('totalMarks', totalMarks)
          ..add('questionIds', questionIds))
        .toString();
  }
}

class $AssessmentCreateBuilder
    implements
        Builder<$AssessmentCreate, $AssessmentCreateBuilder>,
        AssessmentCreateBuilder {
  _$$AssessmentCreate? _$v;

  String? _teachingAssignmentId;
  String? get teachingAssignmentId => _$this._teachingAssignmentId;
  set teachingAssignmentId(covariant String? teachingAssignmentId) =>
      _$this._teachingAssignmentId = teachingAssignmentId;

  String? _title;
  String? get title => _$this._title;
  set title(covariant String? title) => _$this._title = title;

  String? _instructions;
  String? get instructions => _$this._instructions;
  set instructions(covariant String? instructions) =>
      _$this._instructions = instructions;

  AssessmentCreateAssessmentTypeEnum? _assessmentType;
  AssessmentCreateAssessmentTypeEnum? get assessmentType =>
      _$this._assessmentType;
  set assessmentType(
          covariant AssessmentCreateAssessmentTypeEnum? assessmentType) =>
      _$this._assessmentType = assessmentType;

  DateTime? _startsAt;
  DateTime? get startsAt => _$this._startsAt;
  set startsAt(covariant DateTime? startsAt) => _$this._startsAt = startsAt;

  DateTime? _endsAt;
  DateTime? get endsAt => _$this._endsAt;
  set endsAt(covariant DateTime? endsAt) => _$this._endsAt = endsAt;

  int? _durationMinutes;
  int? get durationMinutes => _$this._durationMinutes;
  set durationMinutes(covariant int? durationMinutes) =>
      _$this._durationMinutes = durationMinutes;

  num? _totalMarks;
  num? get totalMarks => _$this._totalMarks;
  set totalMarks(covariant num? totalMarks) => _$this._totalMarks = totalMarks;

  ListBuilder<String>? _questionIds;
  ListBuilder<String> get questionIds =>
      _$this._questionIds ??= ListBuilder<String>();
  set questionIds(covariant ListBuilder<String>? questionIds) =>
      _$this._questionIds = questionIds;

  $AssessmentCreateBuilder() {
    $AssessmentCreate._defaults(this);
  }

  $AssessmentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _teachingAssignmentId = $v.teachingAssignmentId;
      _title = $v.title;
      _instructions = $v.instructions;
      _assessmentType = $v.assessmentType;
      _startsAt = $v.startsAt;
      _endsAt = $v.endsAt;
      _durationMinutes = $v.durationMinutes;
      _totalMarks = $v.totalMarks;
      _questionIds = $v.questionIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $AssessmentCreate other) {
    _$v = other as _$$AssessmentCreate;
  }

  @override
  void update(void Function($AssessmentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $AssessmentCreate build() => _build();

  _$$AssessmentCreate _build() {
    _$$AssessmentCreate _$result;
    try {
      _$result = _$v ??
          _$$AssessmentCreate._(
            teachingAssignmentId: BuiltValueNullFieldError.checkNotNull(
                teachingAssignmentId,
                r'$AssessmentCreate',
                'teachingAssignmentId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'$AssessmentCreate', 'title'),
            instructions: instructions,
            assessmentType: assessmentType,
            startsAt: startsAt,
            endsAt: endsAt,
            durationMinutes: durationMinutes,
            totalMarks: BuiltValueNullFieldError.checkNotNull(
                totalMarks, r'$AssessmentCreate', 'totalMarks'),
            questionIds: questionIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'questionIds';
        questionIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$AssessmentCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
