// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_review.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SubmissionReview extends SubmissionReview {
  @override
  final num marksAwarded;
  @override
  final String? teacherFeedback;

  factory _$SubmissionReview(
          [void Function(SubmissionReviewBuilder)? updates]) =>
      (SubmissionReviewBuilder()..update(updates))._build();

  _$SubmissionReview._({required this.marksAwarded, this.teacherFeedback})
      : super._();
  @override
  SubmissionReview rebuild(void Function(SubmissionReviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SubmissionReviewBuilder toBuilder() =>
      SubmissionReviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SubmissionReview &&
        marksAwarded == other.marksAwarded &&
        teacherFeedback == other.teacherFeedback;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, marksAwarded.hashCode);
    _$hash = $jc(_$hash, teacherFeedback.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SubmissionReview')
          ..add('marksAwarded', marksAwarded)
          ..add('teacherFeedback', teacherFeedback))
        .toString();
  }
}

class SubmissionReviewBuilder
    implements Builder<SubmissionReview, SubmissionReviewBuilder> {
  _$SubmissionReview? _$v;

  num? _marksAwarded;
  num? get marksAwarded => _$this._marksAwarded;
  set marksAwarded(num? marksAwarded) => _$this._marksAwarded = marksAwarded;

  String? _teacherFeedback;
  String? get teacherFeedback => _$this._teacherFeedback;
  set teacherFeedback(String? teacherFeedback) =>
      _$this._teacherFeedback = teacherFeedback;

  SubmissionReviewBuilder() {
    SubmissionReview._defaults(this);
  }

  SubmissionReviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _marksAwarded = $v.marksAwarded;
      _teacherFeedback = $v.teacherFeedback;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SubmissionReview other) {
    _$v = other as _$SubmissionReview;
  }

  @override
  void update(void Function(SubmissionReviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SubmissionReview build() => _build();

  _$SubmissionReview _build() {
    final _$result = _$v ??
        _$SubmissionReview._(
          marksAwarded: BuiltValueNullFieldError.checkNotNull(
              marksAwarded, r'SubmissionReview', 'marksAwarded'),
          teacherFeedback: teacherFeedback,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
