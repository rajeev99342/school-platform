// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assessment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssessmentAssessmentTypeEnum _$assessmentAssessmentTypeEnum_QUIZ =
    const AssessmentAssessmentTypeEnum._('QUIZ');
const AssessmentAssessmentTypeEnum _$assessmentAssessmentTypeEnum_UNIT_TEST =
    const AssessmentAssessmentTypeEnum._('UNIT_TEST');
const AssessmentAssessmentTypeEnum _$assessmentAssessmentTypeEnum_EXAM =
    const AssessmentAssessmentTypeEnum._('EXAM');
const AssessmentAssessmentTypeEnum _$assessmentAssessmentTypeEnum_PRACTICE =
    const AssessmentAssessmentTypeEnum._('PRACTICE');

AssessmentAssessmentTypeEnum _$assessmentAssessmentTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'QUIZ':
      return _$assessmentAssessmentTypeEnum_QUIZ;
    case 'UNIT_TEST':
      return _$assessmentAssessmentTypeEnum_UNIT_TEST;
    case 'EXAM':
      return _$assessmentAssessmentTypeEnum_EXAM;
    case 'PRACTICE':
      return _$assessmentAssessmentTypeEnum_PRACTICE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssessmentAssessmentTypeEnum>
    _$assessmentAssessmentTypeEnumValues =
    BuiltSet<AssessmentAssessmentTypeEnum>(const <AssessmentAssessmentTypeEnum>[
  _$assessmentAssessmentTypeEnum_QUIZ,
  _$assessmentAssessmentTypeEnum_UNIT_TEST,
  _$assessmentAssessmentTypeEnum_EXAM,
  _$assessmentAssessmentTypeEnum_PRACTICE,
]);

Serializer<AssessmentAssessmentTypeEnum>
    _$assessmentAssessmentTypeEnumSerializer =
    _$AssessmentAssessmentTypeEnumSerializer();

class _$AssessmentAssessmentTypeEnumSerializer
    implements PrimitiveSerializer<AssessmentAssessmentTypeEnum> {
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
  final Iterable<Type> types = const <Type>[AssessmentAssessmentTypeEnum];
  @override
  final String wireName = 'AssessmentAssessmentTypeEnum';

  @override
  Object serialize(Serializers serializers, AssessmentAssessmentTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AssessmentAssessmentTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AssessmentAssessmentTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$Assessment extends Assessment {
  @override
  final DateTime? publishedAt;
  @override
  final String? id;
  @override
  final String? status;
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

  factory _$Assessment([void Function(AssessmentBuilder)? updates]) =>
      (AssessmentBuilder()..update(updates))._build();

  _$Assessment._(
      {this.publishedAt,
      this.id,
      this.status,
      required this.teachingAssignmentId,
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
  Assessment rebuild(void Function(AssessmentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssessmentBuilder toBuilder() => AssessmentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Assessment &&
        publishedAt == other.publishedAt &&
        id == other.id &&
        status == other.status &&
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
    _$hash = $jc(_$hash, publishedAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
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
    return (newBuiltValueToStringHelper(r'Assessment')
          ..add('publishedAt', publishedAt)
          ..add('id', id)
          ..add('status', status)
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

class AssessmentBuilder
    implements Builder<Assessment, AssessmentBuilder>, AssessmentCreateBuilder {
  _$Assessment? _$v;

  DateTime? _publishedAt;
  DateTime? get publishedAt => _$this._publishedAt;
  set publishedAt(covariant DateTime? publishedAt) =>
      _$this._publishedAt = publishedAt;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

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

  AssessmentBuilder() {
    Assessment._defaults(this);
  }

  AssessmentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _publishedAt = $v.publishedAt;
      _id = $v.id;
      _status = $v.status;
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
  void replace(covariant Assessment other) {
    _$v = other as _$Assessment;
  }

  @override
  void update(void Function(AssessmentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Assessment build() => _build();

  _$Assessment _build() {
    _$Assessment _$result;
    try {
      _$result = _$v ??
          _$Assessment._(
            publishedAt: publishedAt,
            id: id,
            status: status,
            teachingAssignmentId: BuiltValueNullFieldError.checkNotNull(
                teachingAssignmentId, r'Assessment', 'teachingAssignmentId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'Assessment', 'title'),
            instructions: instructions,
            assessmentType: assessmentType,
            startsAt: startsAt,
            endsAt: endsAt,
            durationMinutes: durationMinutes,
            totalMarks: BuiltValueNullFieldError.checkNotNull(
                totalMarks, r'Assessment', 'totalMarks'),
            questionIds: questionIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'questionIds';
        questionIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Assessment', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
