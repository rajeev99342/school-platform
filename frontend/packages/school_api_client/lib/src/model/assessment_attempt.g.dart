// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assessment_attempt.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssessmentAttemptStatusEnum _$assessmentAttemptStatusEnum_IN_PROGRESS =
    const AssessmentAttemptStatusEnum._('IN_PROGRESS');
const AssessmentAttemptStatusEnum _$assessmentAttemptStatusEnum_SUBMITTED =
    const AssessmentAttemptStatusEnum._('SUBMITTED');
const AssessmentAttemptStatusEnum _$assessmentAttemptStatusEnum_AUTO_SUBMITTED =
    const AssessmentAttemptStatusEnum._('AUTO_SUBMITTED');
const AssessmentAttemptStatusEnum _$assessmentAttemptStatusEnum_REVIEWED =
    const AssessmentAttemptStatusEnum._('REVIEWED');

AssessmentAttemptStatusEnum _$assessmentAttemptStatusEnumValueOf(String name) {
  switch (name) {
    case 'IN_PROGRESS':
      return _$assessmentAttemptStatusEnum_IN_PROGRESS;
    case 'SUBMITTED':
      return _$assessmentAttemptStatusEnum_SUBMITTED;
    case 'AUTO_SUBMITTED':
      return _$assessmentAttemptStatusEnum_AUTO_SUBMITTED;
    case 'REVIEWED':
      return _$assessmentAttemptStatusEnum_REVIEWED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssessmentAttemptStatusEnum>
    _$assessmentAttemptStatusEnumValues =
    BuiltSet<AssessmentAttemptStatusEnum>(const <AssessmentAttemptStatusEnum>[
  _$assessmentAttemptStatusEnum_IN_PROGRESS,
  _$assessmentAttemptStatusEnum_SUBMITTED,
  _$assessmentAttemptStatusEnum_AUTO_SUBMITTED,
  _$assessmentAttemptStatusEnum_REVIEWED,
]);

Serializer<AssessmentAttemptStatusEnum>
    _$assessmentAttemptStatusEnumSerializer =
    _$AssessmentAttemptStatusEnumSerializer();

class _$AssessmentAttemptStatusEnumSerializer
    implements PrimitiveSerializer<AssessmentAttemptStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'IN_PROGRESS': 'IN_PROGRESS',
    'SUBMITTED': 'SUBMITTED',
    'AUTO_SUBMITTED': 'AUTO_SUBMITTED',
    'REVIEWED': 'REVIEWED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'IN_PROGRESS': 'IN_PROGRESS',
    'SUBMITTED': 'SUBMITTED',
    'AUTO_SUBMITTED': 'AUTO_SUBMITTED',
    'REVIEWED': 'REVIEWED',
  };

  @override
  final Iterable<Type> types = const <Type>[AssessmentAttemptStatusEnum];
  @override
  final String wireName = 'AssessmentAttemptStatusEnum';

  @override
  Object serialize(Serializers serializers, AssessmentAttemptStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AssessmentAttemptStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AssessmentAttemptStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AssessmentAttempt extends AssessmentAttempt {
  @override
  final String? id;
  @override
  final String? assessmentId;
  @override
  final AssessmentAttemptStatusEnum? status;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? submittedAt;
  @override
  final num? score;

  factory _$AssessmentAttempt(
          [void Function(AssessmentAttemptBuilder)? updates]) =>
      (AssessmentAttemptBuilder()..update(updates))._build();

  _$AssessmentAttempt._(
      {this.id,
      this.assessmentId,
      this.status,
      this.startedAt,
      this.submittedAt,
      this.score})
      : super._();
  @override
  AssessmentAttempt rebuild(void Function(AssessmentAttemptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssessmentAttemptBuilder toBuilder() =>
      AssessmentAttemptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssessmentAttempt &&
        id == other.id &&
        assessmentId == other.assessmentId &&
        status == other.status &&
        startedAt == other.startedAt &&
        submittedAt == other.submittedAt &&
        score == other.score;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, assessmentId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, submittedAt.hashCode);
    _$hash = $jc(_$hash, score.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssessmentAttempt')
          ..add('id', id)
          ..add('assessmentId', assessmentId)
          ..add('status', status)
          ..add('startedAt', startedAt)
          ..add('submittedAt', submittedAt)
          ..add('score', score))
        .toString();
  }
}

class AssessmentAttemptBuilder
    implements Builder<AssessmentAttempt, AssessmentAttemptBuilder> {
  _$AssessmentAttempt? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _assessmentId;
  String? get assessmentId => _$this._assessmentId;
  set assessmentId(String? assessmentId) => _$this._assessmentId = assessmentId;

  AssessmentAttemptStatusEnum? _status;
  AssessmentAttemptStatusEnum? get status => _$this._status;
  set status(AssessmentAttemptStatusEnum? status) => _$this._status = status;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  DateTime? _submittedAt;
  DateTime? get submittedAt => _$this._submittedAt;
  set submittedAt(DateTime? submittedAt) => _$this._submittedAt = submittedAt;

  num? _score;
  num? get score => _$this._score;
  set score(num? score) => _$this._score = score;

  AssessmentAttemptBuilder() {
    AssessmentAttempt._defaults(this);
  }

  AssessmentAttemptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _assessmentId = $v.assessmentId;
      _status = $v.status;
      _startedAt = $v.startedAt;
      _submittedAt = $v.submittedAt;
      _score = $v.score;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssessmentAttempt other) {
    _$v = other as _$AssessmentAttempt;
  }

  @override
  void update(void Function(AssessmentAttemptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssessmentAttempt build() => _build();

  _$AssessmentAttempt _build() {
    final _$result = _$v ??
        _$AssessmentAttempt._(
          id: id,
          assessmentId: assessmentId,
          status: status,
          startedAt: startedAt,
          submittedAt: submittedAt,
          score: score,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
