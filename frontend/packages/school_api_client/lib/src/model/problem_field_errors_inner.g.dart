// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem_field_errors_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProblemFieldErrorsInner extends ProblemFieldErrorsInner {
  @override
  final String field;
  @override
  final String message;

  factory _$ProblemFieldErrorsInner(
          [void Function(ProblemFieldErrorsInnerBuilder)? updates]) =>
      (ProblemFieldErrorsInnerBuilder()..update(updates))._build();

  _$ProblemFieldErrorsInner._({required this.field, required this.message})
      : super._();
  @override
  ProblemFieldErrorsInner rebuild(
          void Function(ProblemFieldErrorsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProblemFieldErrorsInnerBuilder toBuilder() =>
      ProblemFieldErrorsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProblemFieldErrorsInner &&
        field == other.field &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, field.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProblemFieldErrorsInner')
          ..add('field', field)
          ..add('message', message))
        .toString();
  }
}

class ProblemFieldErrorsInnerBuilder
    implements
        Builder<ProblemFieldErrorsInner, ProblemFieldErrorsInnerBuilder> {
  _$ProblemFieldErrorsInner? _$v;

  String? _field;
  String? get field => _$this._field;
  set field(String? field) => _$this._field = field;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ProblemFieldErrorsInnerBuilder() {
    ProblemFieldErrorsInner._defaults(this);
  }

  ProblemFieldErrorsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _field = $v.field;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProblemFieldErrorsInner other) {
    _$v = other as _$ProblemFieldErrorsInner;
  }

  @override
  void update(void Function(ProblemFieldErrorsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProblemFieldErrorsInner build() => _build();

  _$ProblemFieldErrorsInner _build() {
    final _$result = _$v ??
        _$ProblemFieldErrorsInner._(
          field: BuiltValueNullFieldError.checkNotNull(
              field, r'ProblemFieldErrorsInner', 'field'),
          message: BuiltValueNullFieldError.checkNotNull(
              message, r'ProblemFieldErrorsInner', 'message'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
