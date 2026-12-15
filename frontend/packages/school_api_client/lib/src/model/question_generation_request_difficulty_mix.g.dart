// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_generation_request_difficulty_mix.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionGenerationRequestDifficultyMix
    extends QuestionGenerationRequestDifficultyMix {
  @override
  final int? easy;
  @override
  final int? medium;
  @override
  final int? hard;

  factory _$QuestionGenerationRequestDifficultyMix(
          [void Function(QuestionGenerationRequestDifficultyMixBuilder)?
              updates]) =>
      (QuestionGenerationRequestDifficultyMixBuilder()..update(updates))
          ._build();

  _$QuestionGenerationRequestDifficultyMix._(
      {this.easy, this.medium, this.hard})
      : super._();
  @override
  QuestionGenerationRequestDifficultyMix rebuild(
          void Function(QuestionGenerationRequestDifficultyMixBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionGenerationRequestDifficultyMixBuilder toBuilder() =>
      QuestionGenerationRequestDifficultyMixBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionGenerationRequestDifficultyMix &&
        easy == other.easy &&
        medium == other.medium &&
        hard == other.hard;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, easy.hashCode);
    _$hash = $jc(_$hash, medium.hashCode);
    _$hash = $jc(_$hash, hard.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'QuestionGenerationRequestDifficultyMix')
          ..add('easy', easy)
          ..add('medium', medium)
          ..add('hard', hard))
        .toString();
  }
}

class QuestionGenerationRequestDifficultyMixBuilder
    implements
        Builder<QuestionGenerationRequestDifficultyMix,
            QuestionGenerationRequestDifficultyMixBuilder> {
  _$QuestionGenerationRequestDifficultyMix? _$v;

  int? _easy;
  int? get easy => _$this._easy;
  set easy(int? easy) => _$this._easy = easy;

  int? _medium;
  int? get medium => _$this._medium;
  set medium(int? medium) => _$this._medium = medium;

  int? _hard;
  int? get hard => _$this._hard;
  set hard(int? hard) => _$this._hard = hard;

  QuestionGenerationRequestDifficultyMixBuilder() {
    QuestionGenerationRequestDifficultyMix._defaults(this);
  }

  QuestionGenerationRequestDifficultyMixBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _easy = $v.easy;
      _medium = $v.medium;
      _hard = $v.hard;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionGenerationRequestDifficultyMix other) {
    _$v = other as _$QuestionGenerationRequestDifficultyMix;
  }

  @override
  void update(
      void Function(QuestionGenerationRequestDifficultyMixBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionGenerationRequestDifficultyMix build() => _build();

  _$QuestionGenerationRequestDifficultyMix _build() {
    final _$result = _$v ??
        _$QuestionGenerationRequestDifficultyMix._(
          easy: easy,
          medium: medium,
          hard: hard,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
