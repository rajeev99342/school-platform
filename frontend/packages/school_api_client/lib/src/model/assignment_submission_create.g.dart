// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_submission_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssignmentSubmissionCreate extends AssignmentSubmissionCreate {
  @override
  final String? textResponse;
  @override
  final BuiltList<String>? fileIds;

  factory _$AssignmentSubmissionCreate(
          [void Function(AssignmentSubmissionCreateBuilder)? updates]) =>
      (AssignmentSubmissionCreateBuilder()..update(updates))._build();

  _$AssignmentSubmissionCreate._({this.textResponse, this.fileIds}) : super._();
  @override
  AssignmentSubmissionCreate rebuild(
          void Function(AssignmentSubmissionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentSubmissionCreateBuilder toBuilder() =>
      AssignmentSubmissionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentSubmissionCreate &&
        textResponse == other.textResponse &&
        fileIds == other.fileIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, textResponse.hashCode);
    _$hash = $jc(_$hash, fileIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentSubmissionCreate')
          ..add('textResponse', textResponse)
          ..add('fileIds', fileIds))
        .toString();
  }
}

class AssignmentSubmissionCreateBuilder
    implements
        Builder<AssignmentSubmissionCreate, AssignmentSubmissionCreateBuilder> {
  _$AssignmentSubmissionCreate? _$v;

  String? _textResponse;
  String? get textResponse => _$this._textResponse;
  set textResponse(String? textResponse) => _$this._textResponse = textResponse;

  ListBuilder<String>? _fileIds;
  ListBuilder<String> get fileIds => _$this._fileIds ??= ListBuilder<String>();
  set fileIds(ListBuilder<String>? fileIds) => _$this._fileIds = fileIds;

  AssignmentSubmissionCreateBuilder() {
    AssignmentSubmissionCreate._defaults(this);
  }

  AssignmentSubmissionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _textResponse = $v.textResponse;
      _fileIds = $v.fileIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentSubmissionCreate other) {
    _$v = other as _$AssignmentSubmissionCreate;
  }

  @override
  void update(void Function(AssignmentSubmissionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentSubmissionCreate build() => _build();

  _$AssignmentSubmissionCreate _build() {
    _$AssignmentSubmissionCreate _$result;
    try {
      _$result = _$v ??
          _$AssignmentSubmissionCreate._(
            textResponse: textResponse,
            fileIds: _fileIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fileIds';
        _fileIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AssignmentSubmissionCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
