// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class AssignmentCreateBuilder {
  void replace(AssignmentCreate other);
  void update(void Function(AssignmentCreateBuilder) updates);
  String? get teachingAssignmentId;
  set teachingAssignmentId(String? teachingAssignmentId);

  String? get title;
  set title(String? title);

  String? get instructions;
  set instructions(String? instructions);

  DateTime? get assignedAt;
  set assignedAt(DateTime? assignedAt);

  DateTime? get dueAt;
  set dueAt(DateTime? dueAt);

  num? get maxMarks;
  set maxMarks(num? maxMarks);

  ListBuilder<String> get attachmentFileIds;
  set attachmentFileIds(ListBuilder<String>? attachmentFileIds);
}

class _$$AssignmentCreate extends $AssignmentCreate {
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

  factory _$$AssignmentCreate(
          [void Function($AssignmentCreateBuilder)? updates]) =>
      ($AssignmentCreateBuilder()..update(updates))._build();

  _$$AssignmentCreate._(
      {required this.teachingAssignmentId,
      required this.title,
      this.instructions,
      required this.assignedAt,
      this.dueAt,
      this.maxMarks,
      this.attachmentFileIds})
      : super._();
  @override
  $AssignmentCreate rebuild(void Function($AssignmentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $AssignmentCreateBuilder toBuilder() =>
      $AssignmentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $AssignmentCreate &&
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
    return (newBuiltValueToStringHelper(r'$AssignmentCreate')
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

class $AssignmentCreateBuilder
    implements
        Builder<$AssignmentCreate, $AssignmentCreateBuilder>,
        AssignmentCreateBuilder {
  _$$AssignmentCreate? _$v;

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

  $AssignmentCreateBuilder() {
    $AssignmentCreate._defaults(this);
  }

  $AssignmentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(covariant $AssignmentCreate other) {
    _$v = other as _$$AssignmentCreate;
  }

  @override
  void update(void Function($AssignmentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $AssignmentCreate build() => _build();

  _$$AssignmentCreate _build() {
    _$$AssignmentCreate _$result;
    try {
      _$result = _$v ??
          _$$AssignmentCreate._(
            teachingAssignmentId: BuiltValueNullFieldError.checkNotNull(
                teachingAssignmentId,
                r'$AssignmentCreate',
                'teachingAssignmentId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'$AssignmentCreate', 'title'),
            instructions: instructions,
            assignedAt: BuiltValueNullFieldError.checkNotNull(
                assignedAt, r'$AssignmentCreate', 'assignedAt'),
            dueAt: dueAt,
            maxMarks: maxMarks,
            attachmentFileIds: _attachmentFileIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attachmentFileIds';
        _attachmentFileIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$AssignmentCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
