// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_job.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AiJobStatusEnum _$aiJobStatusEnum_QUEUED =
    const AiJobStatusEnum._('QUEUED');
const AiJobStatusEnum _$aiJobStatusEnum_RUNNING =
    const AiJobStatusEnum._('RUNNING');
const AiJobStatusEnum _$aiJobStatusEnum_SUCCEEDED =
    const AiJobStatusEnum._('SUCCEEDED');
const AiJobStatusEnum _$aiJobStatusEnum_FAILED =
    const AiJobStatusEnum._('FAILED');
const AiJobStatusEnum _$aiJobStatusEnum_CANCELLED =
    const AiJobStatusEnum._('CANCELLED');

AiJobStatusEnum _$aiJobStatusEnumValueOf(String name) {
  switch (name) {
    case 'QUEUED':
      return _$aiJobStatusEnum_QUEUED;
    case 'RUNNING':
      return _$aiJobStatusEnum_RUNNING;
    case 'SUCCEEDED':
      return _$aiJobStatusEnum_SUCCEEDED;
    case 'FAILED':
      return _$aiJobStatusEnum_FAILED;
    case 'CANCELLED':
      return _$aiJobStatusEnum_CANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AiJobStatusEnum> _$aiJobStatusEnumValues =
    BuiltSet<AiJobStatusEnum>(const <AiJobStatusEnum>[
  _$aiJobStatusEnum_QUEUED,
  _$aiJobStatusEnum_RUNNING,
  _$aiJobStatusEnum_SUCCEEDED,
  _$aiJobStatusEnum_FAILED,
  _$aiJobStatusEnum_CANCELLED,
]);

Serializer<AiJobStatusEnum> _$aiJobStatusEnumSerializer =
    _$AiJobStatusEnumSerializer();

class _$AiJobStatusEnumSerializer
    implements PrimitiveSerializer<AiJobStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'QUEUED': 'QUEUED',
    'RUNNING': 'RUNNING',
    'SUCCEEDED': 'SUCCEEDED',
    'FAILED': 'FAILED',
    'CANCELLED': 'CANCELLED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'QUEUED': 'QUEUED',
    'RUNNING': 'RUNNING',
    'SUCCEEDED': 'SUCCEEDED',
    'FAILED': 'FAILED',
    'CANCELLED': 'CANCELLED',
  };

  @override
  final Iterable<Type> types = const <Type>[AiJobStatusEnum];
  @override
  final String wireName = 'AiJobStatusEnum';

  @override
  Object serialize(Serializers serializers, AiJobStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AiJobStatusEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AiJobStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AiJob extends AiJob {
  @override
  final String? id;
  @override
  final String? jobType;
  @override
  final AiJobStatusEnum? status;
  @override
  final int? progressPercent;
  @override
  final BuiltList<AiJobCandidateQuestionsInner>? candidateQuestions;

  factory _$AiJob([void Function(AiJobBuilder)? updates]) =>
      (AiJobBuilder()..update(updates))._build();

  _$AiJob._(
      {this.id,
      this.jobType,
      this.status,
      this.progressPercent,
      this.candidateQuestions})
      : super._();
  @override
  AiJob rebuild(void Function(AiJobBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiJobBuilder toBuilder() => AiJobBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiJob &&
        id == other.id &&
        jobType == other.jobType &&
        status == other.status &&
        progressPercent == other.progressPercent &&
        candidateQuestions == other.candidateQuestions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, jobType.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, progressPercent.hashCode);
    _$hash = $jc(_$hash, candidateQuestions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiJob')
          ..add('id', id)
          ..add('jobType', jobType)
          ..add('status', status)
          ..add('progressPercent', progressPercent)
          ..add('candidateQuestions', candidateQuestions))
        .toString();
  }
}

class AiJobBuilder implements Builder<AiJob, AiJobBuilder> {
  _$AiJob? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _jobType;
  String? get jobType => _$this._jobType;
  set jobType(String? jobType) => _$this._jobType = jobType;

  AiJobStatusEnum? _status;
  AiJobStatusEnum? get status => _$this._status;
  set status(AiJobStatusEnum? status) => _$this._status = status;

  int? _progressPercent;
  int? get progressPercent => _$this._progressPercent;
  set progressPercent(int? progressPercent) =>
      _$this._progressPercent = progressPercent;

  ListBuilder<AiJobCandidateQuestionsInner>? _candidateQuestions;
  ListBuilder<AiJobCandidateQuestionsInner> get candidateQuestions =>
      _$this._candidateQuestions ??=
          ListBuilder<AiJobCandidateQuestionsInner>();
  set candidateQuestions(
          ListBuilder<AiJobCandidateQuestionsInner>? candidateQuestions) =>
      _$this._candidateQuestions = candidateQuestions;

  AiJobBuilder() {
    AiJob._defaults(this);
  }

  AiJobBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _jobType = $v.jobType;
      _status = $v.status;
      _progressPercent = $v.progressPercent;
      _candidateQuestions = $v.candidateQuestions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiJob other) {
    _$v = other as _$AiJob;
  }

  @override
  void update(void Function(AiJobBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiJob build() => _build();

  _$AiJob _build() {
    _$AiJob _$result;
    try {
      _$result = _$v ??
          _$AiJob._(
            id: id,
            jobType: jobType,
            status: status,
            progressPercent: progressPercent,
            candidateQuestions: _candidateQuestions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'candidateQuestions';
        _candidateQuestions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'AiJob', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
