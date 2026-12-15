// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_performance.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SectionPerformance extends SectionPerformance {
  @override
  final String? sectionId;
  @override
  final int? studentCount;
  @override
  final num? averageScorePercent;
  @override
  final BuiltList<SectionPerformanceTopicBreakdownInner>? topicBreakdown;
  @override
  final DateTime? generatedAt;

  factory _$SectionPerformance(
          [void Function(SectionPerformanceBuilder)? updates]) =>
      (SectionPerformanceBuilder()..update(updates))._build();

  _$SectionPerformance._(
      {this.sectionId,
      this.studentCount,
      this.averageScorePercent,
      this.topicBreakdown,
      this.generatedAt})
      : super._();
  @override
  SectionPerformance rebuild(
          void Function(SectionPerformanceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionPerformanceBuilder toBuilder() =>
      SectionPerformanceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionPerformance &&
        sectionId == other.sectionId &&
        studentCount == other.studentCount &&
        averageScorePercent == other.averageScorePercent &&
        topicBreakdown == other.topicBreakdown &&
        generatedAt == other.generatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, studentCount.hashCode);
    _$hash = $jc(_$hash, averageScorePercent.hashCode);
    _$hash = $jc(_$hash, topicBreakdown.hashCode);
    _$hash = $jc(_$hash, generatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionPerformance')
          ..add('sectionId', sectionId)
          ..add('studentCount', studentCount)
          ..add('averageScorePercent', averageScorePercent)
          ..add('topicBreakdown', topicBreakdown)
          ..add('generatedAt', generatedAt))
        .toString();
  }
}

class SectionPerformanceBuilder
    implements Builder<SectionPerformance, SectionPerformanceBuilder> {
  _$SectionPerformance? _$v;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(String? sectionId) => _$this._sectionId = sectionId;

  int? _studentCount;
  int? get studentCount => _$this._studentCount;
  set studentCount(int? studentCount) => _$this._studentCount = studentCount;

  num? _averageScorePercent;
  num? get averageScorePercent => _$this._averageScorePercent;
  set averageScorePercent(num? averageScorePercent) =>
      _$this._averageScorePercent = averageScorePercent;

  ListBuilder<SectionPerformanceTopicBreakdownInner>? _topicBreakdown;
  ListBuilder<SectionPerformanceTopicBreakdownInner> get topicBreakdown =>
      _$this._topicBreakdown ??=
          ListBuilder<SectionPerformanceTopicBreakdownInner>();
  set topicBreakdown(
          ListBuilder<SectionPerformanceTopicBreakdownInner>? topicBreakdown) =>
      _$this._topicBreakdown = topicBreakdown;

  DateTime? _generatedAt;
  DateTime? get generatedAt => _$this._generatedAt;
  set generatedAt(DateTime? generatedAt) => _$this._generatedAt = generatedAt;

  SectionPerformanceBuilder() {
    SectionPerformance._defaults(this);
  }

  SectionPerformanceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sectionId = $v.sectionId;
      _studentCount = $v.studentCount;
      _averageScorePercent = $v.averageScorePercent;
      _topicBreakdown = $v.topicBreakdown?.toBuilder();
      _generatedAt = $v.generatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionPerformance other) {
    _$v = other as _$SectionPerformance;
  }

  @override
  void update(void Function(SectionPerformanceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionPerformance build() => _build();

  _$SectionPerformance _build() {
    _$SectionPerformance _$result;
    try {
      _$result = _$v ??
          _$SectionPerformance._(
            sectionId: sectionId,
            studentCount: studentCount,
            averageScorePercent: averageScorePercent,
            topicBreakdown: _topicBreakdown?.build(),
            generatedAt: generatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'topicBreakdown';
        _topicBreakdown?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SectionPerformance', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
