// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_submission.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssignmentSubmission extends AssignmentSubmission {
  @override
  final String? id;
  @override
  final String? assignmentId;
  @override
  final String? studentId;
  @override
  final String? status;
  @override
  final DateTime? submittedAt;
  @override
  final num? marksAwarded;
  @override
  final String? teacherFeedback;

  factory _$AssignmentSubmission(
          [void Function(AssignmentSubmissionBuilder)? updates]) =>
      (AssignmentSubmissionBuilder()..update(updates))._build();

  _$AssignmentSubmission._(
      {this.id,
      this.assignmentId,
      this.studentId,
      this.status,
      this.submittedAt,
      this.marksAwarded,
      this.teacherFeedback})
      : super._();
  @override
  AssignmentSubmission rebuild(
          void Function(AssignmentSubmissionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentSubmissionBuilder toBuilder() =>
      AssignmentSubmissionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentSubmission &&
        id == other.id &&
        assignmentId == other.assignmentId &&
        studentId == other.studentId &&
        status == other.status &&
        submittedAt == other.submittedAt &&
        marksAwarded == other.marksAwarded &&
        teacherFeedback == other.teacherFeedback;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, assignmentId.hashCode);
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, submittedAt.hashCode);
    _$hash = $jc(_$hash, marksAwarded.hashCode);
    _$hash = $jc(_$hash, teacherFeedback.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentSubmission')
          ..add('id', id)
          ..add('assignmentId', assignmentId)
          ..add('studentId', studentId)
          ..add('status', status)
          ..add('submittedAt', submittedAt)
          ..add('marksAwarded', marksAwarded)
          ..add('teacherFeedback', teacherFeedback))
        .toString();
  }
}

class AssignmentSubmissionBuilder
    implements Builder<AssignmentSubmission, AssignmentSubmissionBuilder> {
  _$AssignmentSubmission? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _assignmentId;
  String? get assignmentId => _$this._assignmentId;
  set assignmentId(String? assignmentId) => _$this._assignmentId = assignmentId;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(String? studentId) => _$this._studentId = studentId;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  DateTime? _submittedAt;
  DateTime? get submittedAt => _$this._submittedAt;
  set submittedAt(DateTime? submittedAt) => _$this._submittedAt = submittedAt;

  num? _marksAwarded;
  num? get marksAwarded => _$this._marksAwarded;
  set marksAwarded(num? marksAwarded) => _$this._marksAwarded = marksAwarded;

  String? _teacherFeedback;
  String? get teacherFeedback => _$this._teacherFeedback;
  set teacherFeedback(String? teacherFeedback) =>
      _$this._teacherFeedback = teacherFeedback;

  AssignmentSubmissionBuilder() {
    AssignmentSubmission._defaults(this);
  }

  AssignmentSubmissionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _assignmentId = $v.assignmentId;
      _studentId = $v.studentId;
      _status = $v.status;
      _submittedAt = $v.submittedAt;
      _marksAwarded = $v.marksAwarded;
      _teacherFeedback = $v.teacherFeedback;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentSubmission other) {
    _$v = other as _$AssignmentSubmission;
  }

  @override
  void update(void Function(AssignmentSubmissionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentSubmission build() => _build();

  _$AssignmentSubmission _build() {
    final _$result = _$v ??
        _$AssignmentSubmission._(
          id: id,
          assignmentId: assignmentId,
          studentId: studentId,
          status: status,
          submittedAt: submittedAt,
          marksAwarded: marksAwarded,
          teacherFeedback: teacherFeedback,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
