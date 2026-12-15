// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_performance_topic_breakdown_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SectionPerformanceTopicBreakdownInner
    extends SectionPerformanceTopicBreakdownInner {
  @override
  final String? topic;
  @override
  final num? averageScorePercent;
  @override
  final int? studentsBelowThreshold;

  factory _$SectionPerformanceTopicBreakdownInner(
          [void Function(SectionPerformanceTopicBreakdownInnerBuilder)?
              updates]) =>
      (SectionPerformanceTopicBreakdownInnerBuilder()..update(updates))
          ._build();

  _$SectionPerformanceTopicBreakdownInner._(
      {this.topic, this.averageScorePercent, this.studentsBelowThreshold})
      : super._();
  @override
  SectionPerformanceTopicBreakdownInner rebuild(
          void Function(SectionPerformanceTopicBreakdownInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionPerformanceTopicBreakdownInnerBuilder toBuilder() =>
      SectionPerformanceTopicBreakdownInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionPerformanceTopicBreakdownInner &&
        topic == other.topic &&
        averageScorePercent == other.averageScorePercent &&
        studentsBelowThreshold == other.studentsBelowThreshold;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, topic.hashCode);
    _$hash = $jc(_$hash, averageScorePercent.hashCode);
    _$hash = $jc(_$hash, studentsBelowThreshold.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'SectionPerformanceTopicBreakdownInner')
          ..add('topic', topic)
          ..add('averageScorePercent', averageScorePercent)
          ..add('studentsBelowThreshold', studentsBelowThreshold))
        .toString();
  }
}

class SectionPerformanceTopicBreakdownInnerBuilder
    implements
        Builder<SectionPerformanceTopicBreakdownInner,
            SectionPerformanceTopicBreakdownInnerBuilder> {
  _$SectionPerformanceTopicBreakdownInner? _$v;

  String? _topic;
  String? get topic => _$this._topic;
  set topic(String? topic) => _$this._topic = topic;

  num? _averageScorePercent;
  num? get averageScorePercent => _$this._averageScorePercent;
  set averageScorePercent(num? averageScorePercent) =>
      _$this._averageScorePercent = averageScorePercent;

  int? _studentsBelowThreshold;
  int? get studentsBelowThreshold => _$this._studentsBelowThreshold;
  set studentsBelowThreshold(int? studentsBelowThreshold) =>
      _$this._studentsBelowThreshold = studentsBelowThreshold;

  SectionPerformanceTopicBreakdownInnerBuilder() {
    SectionPerformanceTopicBreakdownInner._defaults(this);
  }

  SectionPerformanceTopicBreakdownInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _topic = $v.topic;
      _averageScorePercent = $v.averageScorePercent;
      _studentsBelowThreshold = $v.studentsBelowThreshold;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionPerformanceTopicBreakdownInner other) {
    _$v = other as _$SectionPerformanceTopicBreakdownInner;
  }

  @override
  void update(
      void Function(SectionPerformanceTopicBreakdownInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionPerformanceTopicBreakdownInner build() => _build();

  _$SectionPerformanceTopicBreakdownInner _build() {
    final _$result = _$v ??
        _$SectionPerformanceTopicBreakdownInner._(
          topic: topic,
          averageScorePercent: averageScorePercent,
          studentsBelowThreshold: studentsBelowThreshold,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
