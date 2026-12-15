// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_question_review.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AiQuestionReview extends AiQuestionReview {
  @override
  final BuiltList<AiQuestionReviewDecisionsInner> decisions;

  factory _$AiQuestionReview(
          [void Function(AiQuestionReviewBuilder)? updates]) =>
      (AiQuestionReviewBuilder()..update(updates))._build();

  _$AiQuestionReview._({required this.decisions}) : super._();
  @override
  AiQuestionReview rebuild(void Function(AiQuestionReviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiQuestionReviewBuilder toBuilder() =>
      AiQuestionReviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiQuestionReview && decisions == other.decisions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, decisions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiQuestionReview')
          ..add('decisions', decisions))
        .toString();
  }
}

class AiQuestionReviewBuilder
    implements Builder<AiQuestionReview, AiQuestionReviewBuilder> {
  _$AiQuestionReview? _$v;

  ListBuilder<AiQuestionReviewDecisionsInner>? _decisions;
  ListBuilder<AiQuestionReviewDecisionsInner> get decisions =>
      _$this._decisions ??= ListBuilder<AiQuestionReviewDecisionsInner>();
  set decisions(ListBuilder<AiQuestionReviewDecisionsInner>? decisions) =>
      _$this._decisions = decisions;

  AiQuestionReviewBuilder() {
    AiQuestionReview._defaults(this);
  }

  AiQuestionReviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _decisions = $v.decisions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiQuestionReview other) {
    _$v = other as _$AiQuestionReview;
  }

  @override
  void update(void Function(AiQuestionReviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiQuestionReview build() => _build();

  _$AiQuestionReview _build() {
    _$AiQuestionReview _$result;
    try {
      _$result = _$v ??
          _$AiQuestionReview._(
            decisions: decisions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'decisions';
        decisions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AiQuestionReview', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
