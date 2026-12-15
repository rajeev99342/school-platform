// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_question_review_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AiQuestionReviewResult extends AiQuestionReviewResult {
  @override
  final BuiltList<String>? approvedQuestionIds;
  @override
  final int? rejectedCount;

  factory _$AiQuestionReviewResult(
          [void Function(AiQuestionReviewResultBuilder)? updates]) =>
      (AiQuestionReviewResultBuilder()..update(updates))._build();

  _$AiQuestionReviewResult._({this.approvedQuestionIds, this.rejectedCount})
      : super._();
  @override
  AiQuestionReviewResult rebuild(
          void Function(AiQuestionReviewResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AiQuestionReviewResultBuilder toBuilder() =>
      AiQuestionReviewResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AiQuestionReviewResult &&
        approvedQuestionIds == other.approvedQuestionIds &&
        rejectedCount == other.rejectedCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, approvedQuestionIds.hashCode);
    _$hash = $jc(_$hash, rejectedCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AiQuestionReviewResult')
          ..add('approvedQuestionIds', approvedQuestionIds)
          ..add('rejectedCount', rejectedCount))
        .toString();
  }
}

class AiQuestionReviewResultBuilder
    implements Builder<AiQuestionReviewResult, AiQuestionReviewResultBuilder> {
  _$AiQuestionReviewResult? _$v;

  ListBuilder<String>? _approvedQuestionIds;
  ListBuilder<String> get approvedQuestionIds =>
      _$this._approvedQuestionIds ??= ListBuilder<String>();
  set approvedQuestionIds(ListBuilder<String>? approvedQuestionIds) =>
      _$this._approvedQuestionIds = approvedQuestionIds;

  int? _rejectedCount;
  int? get rejectedCount => _$this._rejectedCount;
  set rejectedCount(int? rejectedCount) =>
      _$this._rejectedCount = rejectedCount;

  AiQuestionReviewResultBuilder() {
    AiQuestionReviewResult._defaults(this);
  }

  AiQuestionReviewResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _approvedQuestionIds = $v.approvedQuestionIds?.toBuilder();
      _rejectedCount = $v.rejectedCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AiQuestionReviewResult other) {
    _$v = other as _$AiQuestionReviewResult;
  }

  @override
  void update(void Function(AiQuestionReviewResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AiQuestionReviewResult build() => _build();

  _$AiQuestionReviewResult _build() {
    _$AiQuestionReviewResult _$result;
    try {
      _$result = _$v ??
          _$AiQuestionReviewResult._(
            approvedQuestionIds: _approvedQuestionIds?.build(),
            rejectedCount: rejectedCount,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'approvedQuestionIds';
        _approvedQuestionIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AiQuestionReviewResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
