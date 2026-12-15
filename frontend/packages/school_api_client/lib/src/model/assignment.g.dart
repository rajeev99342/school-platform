// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Assignment extends Assignment {
  @override
  final AssignmentAllOfSubmissionSummary? submissionSummary;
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
  final DateTime assignedAt;
  @override
  final DateTime? dueAt;
  @override
  final num? maxMarks;
  @override
  final BuiltList<String>? attachmentFileIds;

  factory _$Assignment([void Function(AssignmentBuilder)? updates]) =>
      (AssignmentBuilder()..update(updates))._build();

  _$Assignment._(
      {this.submissionSummary,
      this.id,
      this.status,
      required this.teachingAssignmentId,
      required this.title,
      this.instructions,
      required this.assignedAt,
      this.dueAt,
      this.maxMarks,
      this.attachmentFileIds})
      : super._();
  @override
  Assignment rebuild(void Function(AssignmentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentBuilder toBuilder() => AssignmentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Assignment &&
        submissionSummary == other.submissionSummary &&
        id == other.id &&
        status == other.status &&
        teachingAssignmentId == other.teachingAssignmentId &&
        title == other.title &&
        instructions == other.instructions &&
        assignedAt == other.assignedAt &&
        dueAt == other.dueAt &&
        maxMarks == other.maxMarks &&
        attachmentFileIds == other.attachmentFileIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, submissionSummary.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, teachingAssignmentId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, instructions.hashCode);
    _$hash = $jc(_$hash, assignedAt.hashCode);
    _$hash = $jc(_$hash, dueAt.hashCode);
    _$hash = $jc(_$hash, maxMarks.hashCode);
    _$hash = $jc(_$hash, attachmentFileIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Assignment')
          ..add('submissionSummary', submissionSummary)
          ..add('id', id)
          ..add('status', status)
          ..add('teachingAssignmentId', teachingAssignmentId)
          ..add('title', title)
          ..add('instructions', instructions)
          ..add('assignedAt', assignedAt)
          ..add('dueAt', dueAt)
          ..add('maxMarks', maxMarks)
          ..add('attachmentFileIds', attachmentFileIds))
        .toString();
  }
}

class AssignmentBuilder
    implements Builder<Assignment, AssignmentBuilder>, AssignmentCreateBuilder {
  _$Assignment? _$v;

  AssignmentAllOfSubmissionSummaryBuilder? _submissionSummary;
  AssignmentAllOfSubmissionSummaryBuilder get submissionSummary =>
      _$this._submissionSummary ??= AssignmentAllOfSubmissionSummaryBuilder();
  set submissionSummary(
          covariant AssignmentAllOfSubmissionSummaryBuilder?
              submissionSummary) =>
      _$this._submissionSummary = submissionSummary;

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

  DateTime? _assignedAt;
  DateTime? get assignedAt => _$this._assignedAt;
  set assignedAt(covariant DateTime? assignedAt) =>
      _$this._assignedAt = assignedAt;

  DateTime? _dueAt;
  DateTime? get dueAt => _$this._dueAt;
  set dueAt(covariant DateTime? dueAt) => _$this._dueAt = dueAt;

  num? _maxMarks;
  num? get maxMarks => _$this._maxMarks;
  set maxMarks(covariant num? maxMarks) => _$this._maxMarks = maxMarks;

  ListBuilder<String>? _attachmentFileIds;
  ListBuilder<String> get attachmentFileIds =>
      _$this._attachmentFileIds ??= ListBuilder<String>();
  set attachmentFileIds(covariant ListBuilder<String>? attachmentFileIds) =>
      _$this._attachmentFileIds = attachmentFileIds;

  AssignmentBuilder() {
    Assignment._defaults(this);
  }

  AssignmentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _submissionSummary = $v.submissionSummary?.toBuilder();
      _id = $v.id;
      _status = $v.status;
      _teachingAssignmentId = $v.teachingAssignmentId;
      _title = $v.title;
      _instructions = $v.instructions;
      _assignedAt = $v.assignedAt;
      _dueAt = $v.dueAt;
      _maxMarks = $v.maxMarks;
      _attachmentFileIds = $v.attachmentFileIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Assignment other) {
    _$v = other as _$Assignment;
  }

  @override
  void update(void Function(AssignmentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Assignment build() => _build();

  _$Assignment _build() {
    _$Assignment _$result;
    try {
      _$result = _$v ??
          _$Assignment._(
            submissionSummary: _submissionSummary?.build(),
            id: id,
            status: status,
            teachingAssignmentId: BuiltValueNullFieldError.checkNotNull(
                teachingAssignmentId, r'Assignment', 'teachingAssignmentId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'Assignment', 'title'),
            instructions: instructions,
            assignedAt: BuiltValueNullFieldError.checkNotNull(
                assignedAt, r'Assignment', 'assignedAt'),
            dueAt: dueAt,
            maxMarks: maxMarks,
            attachmentFileIds: _attachmentFileIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submissionSummary';
        _submissionSummary?.build();

        _$failedField = 'attachmentFileIds';
        _attachmentFileIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Assignment', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
