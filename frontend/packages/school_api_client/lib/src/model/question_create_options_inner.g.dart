// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_create_options_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionCreateOptionsInner extends QuestionCreateOptionsInner {
  @override
  final String? key;
  @override
  final String? text;
  @override
  final bool? isCorrect;

  factory _$QuestionCreateOptionsInner(
          [void Function(QuestionCreateOptionsInnerBuilder)? updates]) =>
      (QuestionCreateOptionsInnerBuilder()..update(updates))._build();

  _$QuestionCreateOptionsInner._({this.key, this.text, this.isCorrect})
      : super._();
  @override
  QuestionCreateOptionsInner rebuild(
          void Function(QuestionCreateOptionsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionCreateOptionsInnerBuilder toBuilder() =>
      QuestionCreateOptionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionCreateOptionsInner &&
        key == other.key &&
        text == other.text &&
        isCorrect == other.isCorrect;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, isCorrect.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuestionCreateOptionsInner')
          ..add('key', key)
          ..add('text', text)
          ..add('isCorrect', isCorrect))
        .toString();
  }
}

class QuestionCreateOptionsInnerBuilder
    implements
        Builder<QuestionCreateOptionsInner, QuestionCreateOptionsInnerBuilder> {
  _$QuestionCreateOptionsInner? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  bool? _isCorrect;
  bool? get isCorrect => _$this._isCorrect;
  set isCorrect(bool? isCorrect) => _$this._isCorrect = isCorrect;

  QuestionCreateOptionsInnerBuilder() {
    QuestionCreateOptionsInner._defaults(this);
  }

  QuestionCreateOptionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _text = $v.text;
      _isCorrect = $v.isCorrect;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionCreateOptionsInner other) {
    _$v = other as _$QuestionCreateOptionsInner;
  }

  @override
  void update(void Function(QuestionCreateOptionsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionCreateOptionsInner build() => _build();

  _$QuestionCreateOptionsInner _build() {
    final _$result = _$v ??
        _$QuestionCreateOptionsInner._(
          key: key,
          text: text,
          isCorrect: isCorrect,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
