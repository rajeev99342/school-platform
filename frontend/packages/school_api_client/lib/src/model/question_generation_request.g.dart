// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_generation_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionGenerationRequest extends QuestionGenerationRequest {
  @override
  final String resourceId;
  @override
  final String subjectId;
  @override
  final String targetSectionId;
  @override
  final String? chapterLabel;
  @override
  final QuestionGenerationRequestQuestionCounts questionCounts;
  @override
  final QuestionGenerationRequestDifficultyMix? difficultyMix;
  @override
  final BuiltList<String>? bloomLevels;
  @override
  final String? language;
  @override
  final int? maxSourcePages;

  factory _$QuestionGenerationRequest(
          [void Function(QuestionGenerationRequestBuilder)? updates]) =>
      (QuestionGenerationRequestBuilder()..update(updates))._build();

  _$QuestionGenerationRequest._(
      {required this.resourceId,
      required this.subjectId,
      required this.targetSectionId,
      this.chapterLabel,
      required this.questionCounts,
      this.difficultyMix,
      this.bloomLevels,
      this.language,
      this.maxSourcePages})
      : super._();
  @override
  QuestionGenerationRequest rebuild(
          void Function(QuestionGenerationRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionGenerationRequestBuilder toBuilder() =>
      QuestionGenerationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionGenerationRequest &&
        resourceId == other.resourceId &&
        subjectId == other.subjectId &&
        targetSectionId == other.targetSectionId &&
        chapterLabel == other.chapterLabel &&
        questionCounts == other.questionCounts &&
        difficultyMix == other.difficultyMix &&
        bloomLevels == other.bloomLevels &&
        language == other.language &&
        maxSourcePages == other.maxSourcePages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, resourceId.hashCode);
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, targetSectionId.hashCode);
    _$hash = $jc(_$hash, chapterLabel.hashCode);
    _$hash = $jc(_$hash, questionCounts.hashCode);
    _$hash = $jc(_$hash, difficultyMix.hashCode);
    _$hash = $jc(_$hash, bloomLevels.hashCode);
    _$hash = $jc(_$hash, language.hashCode);
    _$hash = $jc(_$hash, maxSourcePages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuestionGenerationRequest')
          ..add('resourceId', resourceId)
          ..add('subjectId', subjectId)
          ..add('targetSectionId', targetSectionId)
          ..add('chapterLabel', chapterLabel)
          ..add('questionCounts', questionCounts)
          ..add('difficultyMix', difficultyMix)
          ..add('bloomLevels', bloomLevels)
          ..add('language', language)
          ..add('maxSourcePages', maxSourcePages))
        .toString();
  }
}

class QuestionGenerationRequestBuilder
    implements
        Builder<QuestionGenerationRequest, QuestionGenerationRequestBuilder> {
  _$QuestionGenerationRequest? _$v;

  String? _resourceId;
  String? get resourceId => _$this._resourceId;
  set resourceId(String? resourceId) => _$this._resourceId = resourceId;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(String? subjectId) => _$this._subjectId = subjectId;

  String? _targetSectionId;
  String? get targetSectionId => _$this._targetSectionId;
  set targetSectionId(String? targetSectionId) =>
      _$this._targetSectionId = targetSectionId;

  String? _chapterLabel;
  String? get chapterLabel => _$this._chapterLabel;
  set chapterLabel(String? chapterLabel) => _$this._chapterLabel = chapterLabel;

  QuestionGenerationRequestQuestionCountsBuilder? _questionCounts;
  QuestionGenerationRequestQuestionCountsBuilder get questionCounts =>
      _$this._questionCounts ??=
          QuestionGenerationRequestQuestionCountsBuilder();
  set questionCounts(
          QuestionGenerationRequestQuestionCountsBuilder? questionCounts) =>
      _$this._questionCounts = questionCounts;

  QuestionGenerationRequestDifficultyMixBuilder? _difficultyMix;
  QuestionGenerationRequestDifficultyMixBuilder get difficultyMix =>
      _$this._difficultyMix ??= QuestionGenerationRequestDifficultyMixBuilder();
  set difficultyMix(
          QuestionGenerationRequestDifficultyMixBuilder? difficultyMix) =>
      _$this._difficultyMix = difficultyMix;

  ListBuilder<String>? _bloomLevels;
  ListBuilder<String> get bloomLevels =>
      _$this._bloomLevels ??= ListBuilder<String>();
  set bloomLevels(ListBuilder<String>? bloomLevels) =>
      _$this._bloomLevels = bloomLevels;

  String? _language;
  String? get language => _$this._language;
  set language(String? language) => _$this._language = language;

  int? _maxSourcePages;
  int? get maxSourcePages => _$this._maxSourcePages;
  set maxSourcePages(int? maxSourcePages) =>
      _$this._maxSourcePages = maxSourcePages;

  QuestionGenerationRequestBuilder() {
    QuestionGenerationRequest._defaults(this);
  }

  QuestionGenerationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _resourceId = $v.resourceId;
      _subjectId = $v.subjectId;
      _targetSectionId = $v.targetSectionId;
      _chapterLabel = $v.chapterLabel;
      _questionCounts = $v.questionCounts.toBuilder();
      _difficultyMix = $v.difficultyMix?.toBuilder();
      _bloomLevels = $v.bloomLevels?.toBuilder();
      _language = $v.language;
      _maxSourcePages = $v.maxSourcePages;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionGenerationRequest other) {
    _$v = other as _$QuestionGenerationRequest;
  }

  @override
  void update(void Function(QuestionGenerationRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionGenerationRequest build() => _build();

  _$QuestionGenerationRequest _build() {
    _$QuestionGenerationRequest _$result;
    try {
      _$result = _$v ??
          _$QuestionGenerationRequest._(
            resourceId: BuiltValueNullFieldError.checkNotNull(
                resourceId, r'QuestionGenerationRequest', 'resourceId'),
            subjectId: BuiltValueNullFieldError.checkNotNull(
                subjectId, r'QuestionGenerationRequest', 'subjectId'),
            targetSectionId: BuiltValueNullFieldError.checkNotNull(
                targetSectionId,
                r'QuestionGenerationRequest',
                'targetSectionId'),
            chapterLabel: chapterLabel,
            questionCounts: questionCounts.build(),
            difficultyMix: _difficultyMix?.build(),
            bloomLevels: _bloomLevels?.build(),
            language: language,
            maxSourcePages: maxSourcePages,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'questionCounts';
        questionCounts.build();
        _$failedField = 'difficultyMix';
        _difficultyMix?.build();
        _$failedField = 'bloomLevels';
        _bloomLevels?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'QuestionGenerationRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
