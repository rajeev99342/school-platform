// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_generation_request_question_counts.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionGenerationRequestQuestionCounts
    extends QuestionGenerationRequestQuestionCounts {
  @override
  final int? mcq;
  @override
  final int? shortAnswer;
  @override
  final int? longAnswer;

  factory _$QuestionGenerationRequestQuestionCounts(
          [void Function(QuestionGenerationRequestQuestionCountsBuilder)?
              updates]) =>
      (QuestionGenerationRequestQuestionCountsBuilder()..update(updates))
          ._build();

  _$QuestionGenerationRequestQuestionCounts._(
      {this.mcq, this.shortAnswer, this.longAnswer})
      : super._();
  @override
  QuestionGenerationRequestQuestionCounts rebuild(
          void Function(QuestionGenerationRequestQuestionCountsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionGenerationRequestQuestionCountsBuilder toBuilder() =>
      QuestionGenerationRequestQuestionCountsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionGenerationRequestQuestionCounts &&
        mcq == other.mcq &&
        shortAnswer == other.shortAnswer &&
        longAnswer == other.longAnswer;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mcq.hashCode);
    _$hash = $jc(_$hash, shortAnswer.hashCode);
    _$hash = $jc(_$hash, longAnswer.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'QuestionGenerationRequestQuestionCounts')
          ..add('mcq', mcq)
          ..add('shortAnswer', shortAnswer)
          ..add('longAnswer', longAnswer))
        .toString();
  }
}

class QuestionGenerationRequestQuestionCountsBuilder
    implements
        Builder<QuestionGenerationRequestQuestionCounts,
            QuestionGenerationRequestQuestionCountsBuilder> {
  _$QuestionGenerationRequestQuestionCounts? _$v;

  int? _mcq;
  int? get mcq => _$this._mcq;
  set mcq(int? mcq) => _$this._mcq = mcq;

  int? _shortAnswer;
  int? get shortAnswer => _$this._shortAnswer;
  set shortAnswer(int? shortAnswer) => _$this._shortAnswer = shortAnswer;

  int? _longAnswer;
  int? get longAnswer => _$this._longAnswer;
  set longAnswer(int? longAnswer) => _$this._longAnswer = longAnswer;

  QuestionGenerationRequestQuestionCountsBuilder() {
    QuestionGenerationRequestQuestionCounts._defaults(this);
  }

  QuestionGenerationRequestQuestionCountsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mcq = $v.mcq;
      _shortAnswer = $v.shortAnswer;
      _longAnswer = $v.longAnswer;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionGenerationRequestQuestionCounts other) {
    _$v = other as _$QuestionGenerationRequestQuestionCounts;
  }

  @override
  void update(
      void Function(QuestionGenerationRequestQuestionCountsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionGenerationRequestQuestionCounts build() => _build();

  _$QuestionGenerationRequestQuestionCounts _build() {
    final _$result = _$v ??
        _$QuestionGenerationRequestQuestionCounts._(
          mcq: mcq,
          shortAnswer: shortAnswer,
          longAnswer: longAnswer,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
