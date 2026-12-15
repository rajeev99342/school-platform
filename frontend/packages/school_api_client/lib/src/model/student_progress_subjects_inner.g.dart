// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress_subjects_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StudentProgressSubjectsInner extends StudentProgressSubjectsInner {
  @override
  final String? subjectId;
  @override
  final String? subjectName;
  @override
  final num? averageScorePercent;
  @override
  final BuiltList<StudentProgressSubjectsInnerTopicsInner>? topics;

  factory _$StudentProgressSubjectsInner(
          [void Function(StudentProgressSubjectsInnerBuilder)? updates]) =>
      (StudentProgressSubjectsInnerBuilder()..update(updates))._build();

  _$StudentProgressSubjectsInner._(
      {this.subjectId, this.subjectName, this.averageScorePercent, this.topics})
      : super._();
  @override
  StudentProgressSubjectsInner rebuild(
          void Function(StudentProgressSubjectsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentProgressSubjectsInnerBuilder toBuilder() =>
      StudentProgressSubjectsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentProgressSubjectsInner &&
        subjectId == other.subjectId &&
        subjectName == other.subjectName &&
        averageScorePercent == other.averageScorePercent &&
        topics == other.topics;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, subjectName.hashCode);
    _$hash = $jc(_$hash, averageScorePercent.hashCode);
    _$hash = $jc(_$hash, topics.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StudentProgressSubjectsInner')
          ..add('subjectId', subjectId)
          ..add('subjectName', subjectName)
          ..add('averageScorePercent', averageScorePercent)
          ..add('topics', topics))
        .toString();
  }
}

class StudentProgressSubjectsInnerBuilder
    implements
        Builder<StudentProgressSubjectsInner,
            StudentProgressSubjectsInnerBuilder> {
  _$StudentProgressSubjectsInner? _$v;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(String? subjectId) => _$this._subjectId = subjectId;

  String? _subjectName;
  String? get subjectName => _$this._subjectName;
  set subjectName(String? subjectName) => _$this._subjectName = subjectName;

  num? _averageScorePercent;
  num? get averageScorePercent => _$this._averageScorePercent;
  set averageScorePercent(num? averageScorePercent) =>
      _$this._averageScorePercent = averageScorePercent;

  ListBuilder<StudentProgressSubjectsInnerTopicsInner>? _topics;
  ListBuilder<StudentProgressSubjectsInnerTopicsInner> get topics =>
      _$this._topics ??= ListBuilder<StudentProgressSubjectsInnerTopicsInner>();
  set topics(ListBuilder<StudentProgressSubjectsInnerTopicsInner>? topics) =>
      _$this._topics = topics;

  StudentProgressSubjectsInnerBuilder() {
    StudentProgressSubjectsInner._defaults(this);
  }

  StudentProgressSubjectsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _subjectId = $v.subjectId;
      _subjectName = $v.subjectName;
      _averageScorePercent = $v.averageScorePercent;
      _topics = $v.topics?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentProgressSubjectsInner other) {
    _$v = other as _$StudentProgressSubjectsInner;
  }

  @override
  void update(void Function(StudentProgressSubjectsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentProgressSubjectsInner build() => _build();

  _$StudentProgressSubjectsInner _build() {
    _$StudentProgressSubjectsInner _$result;
    try {
      _$result = _$v ??
          _$StudentProgressSubjectsInner._(
            subjectId: subjectId,
            subjectName: subjectName,
            averageScorePercent: averageScorePercent,
            topics: _topics?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'topics';
        _topics?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'StudentProgressSubjectsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
