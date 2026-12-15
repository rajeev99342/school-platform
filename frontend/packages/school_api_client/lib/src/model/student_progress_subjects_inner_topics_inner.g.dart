// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress_subjects_inner_topics_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_LOW_SAMPLE =
    const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum._(
        'LOW_SAMPLE');
const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_INDICATIVE =
    const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum._(
        'INDICATIVE');
const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_STABLE =
    const StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum._(
        'STABLE');

StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumValueOf(
        String name) {
  switch (name) {
    case 'LOW_SAMPLE':
      return _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_LOW_SAMPLE;
    case 'INDICATIVE':
      return _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_INDICATIVE;
    case 'STABLE':
      return _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_STABLE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum>
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumValues =
    BuiltSet<
        StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum>(const <StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum>[
  _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_LOW_SAMPLE,
  _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_INDICATIVE,
  _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum_STABLE,
]);

Serializer<StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum>
    _$studentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumSerializer =
    _$StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumSerializer();

class _$StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnumSerializer
    implements
        PrimitiveSerializer<
            StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LOW_SAMPLE': 'LOW_SAMPLE',
    'INDICATIVE': 'INDICATIVE',
    'STABLE': 'STABLE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LOW_SAMPLE': 'LOW_SAMPLE',
    'INDICATIVE': 'INDICATIVE',
    'STABLE': 'STABLE',
  };

  @override
  final Iterable<Type> types = const <Type>[
    StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum
  ];
  @override
  final String wireName =
      'StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum';

  @override
  Object serialize(Serializers serializers,
          StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$StudentProgressSubjectsInnerTopicsInner
    extends StudentProgressSubjectsInnerTopicsInner {
  @override
  final String? topic;
  @override
  final num? scorePercent;
  @override
  final int? sampleCount;
  @override
  final StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum?
      confidenceLabel;

  factory _$StudentProgressSubjectsInnerTopicsInner(
          [void Function(StudentProgressSubjectsInnerTopicsInnerBuilder)?
              updates]) =>
      (StudentProgressSubjectsInnerTopicsInnerBuilder()..update(updates))
          ._build();

  _$StudentProgressSubjectsInnerTopicsInner._(
      {this.topic, this.scorePercent, this.sampleCount, this.confidenceLabel})
      : super._();
  @override
  StudentProgressSubjectsInnerTopicsInner rebuild(
          void Function(StudentProgressSubjectsInnerTopicsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentProgressSubjectsInnerTopicsInnerBuilder toBuilder() =>
      StudentProgressSubjectsInnerTopicsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentProgressSubjectsInnerTopicsInner &&
        topic == other.topic &&
        scorePercent == other.scorePercent &&
        sampleCount == other.sampleCount &&
        confidenceLabel == other.confidenceLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, topic.hashCode);
    _$hash = $jc(_$hash, scorePercent.hashCode);
    _$hash = $jc(_$hash, sampleCount.hashCode);
    _$hash = $jc(_$hash, confidenceLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'StudentProgressSubjectsInnerTopicsInner')
          ..add('topic', topic)
          ..add('scorePercent', scorePercent)
          ..add('sampleCount', sampleCount)
          ..add('confidenceLabel', confidenceLabel))
        .toString();
  }
}

class StudentProgressSubjectsInnerTopicsInnerBuilder
    implements
        Builder<StudentProgressSubjectsInnerTopicsInner,
            StudentProgressSubjectsInnerTopicsInnerBuilder> {
  _$StudentProgressSubjectsInnerTopicsInner? _$v;

  String? _topic;
  String? get topic => _$this._topic;
  set topic(String? topic) => _$this._topic = topic;

  num? _scorePercent;
  num? get scorePercent => _$this._scorePercent;
  set scorePercent(num? scorePercent) => _$this._scorePercent = scorePercent;

  int? _sampleCount;
  int? get sampleCount => _$this._sampleCount;
  set sampleCount(int? sampleCount) => _$this._sampleCount = sampleCount;

  StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum? _confidenceLabel;
  StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum?
      get confidenceLabel => _$this._confidenceLabel;
  set confidenceLabel(
          StudentProgressSubjectsInnerTopicsInnerConfidenceLabelEnum?
              confidenceLabel) =>
      _$this._confidenceLabel = confidenceLabel;

  StudentProgressSubjectsInnerTopicsInnerBuilder() {
    StudentProgressSubjectsInnerTopicsInner._defaults(this);
  }

  StudentProgressSubjectsInnerTopicsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _topic = $v.topic;
      _scorePercent = $v.scorePercent;
      _sampleCount = $v.sampleCount;
      _confidenceLabel = $v.confidenceLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentProgressSubjectsInnerTopicsInner other) {
    _$v = other as _$StudentProgressSubjectsInnerTopicsInner;
  }

  @override
  void update(
      void Function(StudentProgressSubjectsInnerTopicsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentProgressSubjectsInnerTopicsInner build() => _build();

  _$StudentProgressSubjectsInnerTopicsInner _build() {
    final _$result = _$v ??
        _$StudentProgressSubjectsInnerTopicsInner._(
          topic: topic,
          scorePercent: scorePercent,
          sampleCount: sampleCount,
          confidenceLabel: confidenceLabel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
