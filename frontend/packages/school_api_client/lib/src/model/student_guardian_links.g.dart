// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_guardian_links.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StudentGuardianLinks extends StudentGuardianLinks {
  @override
  final BuiltList<StudentGuardianLinksGuardiansInner> guardians;

  factory _$StudentGuardianLinks(
          [void Function(StudentGuardianLinksBuilder)? updates]) =>
      (StudentGuardianLinksBuilder()..update(updates))._build();

  _$StudentGuardianLinks._({required this.guardians}) : super._();
  @override
  StudentGuardianLinks rebuild(
          void Function(StudentGuardianLinksBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentGuardianLinksBuilder toBuilder() =>
      StudentGuardianLinksBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentGuardianLinks && guardians == other.guardians;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, guardians.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StudentGuardianLinks')
          ..add('guardians', guardians))
        .toString();
  }
}

class StudentGuardianLinksBuilder
    implements Builder<StudentGuardianLinks, StudentGuardianLinksBuilder> {
  _$StudentGuardianLinks? _$v;

  ListBuilder<StudentGuardianLinksGuardiansInner>? _guardians;
  ListBuilder<StudentGuardianLinksGuardiansInner> get guardians =>
      _$this._guardians ??= ListBuilder<StudentGuardianLinksGuardiansInner>();
  set guardians(ListBuilder<StudentGuardianLinksGuardiansInner>? guardians) =>
      _$this._guardians = guardians;

  StudentGuardianLinksBuilder() {
    StudentGuardianLinks._defaults(this);
  }

  StudentGuardianLinksBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _guardians = $v.guardians.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentGuardianLinks other) {
    _$v = other as _$StudentGuardianLinks;
  }

  @override
  void update(void Function(StudentGuardianLinksBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentGuardianLinks build() => _build();

  _$StudentGuardianLinks _build() {
    _$StudentGuardianLinks _$result;
    try {
      _$result = _$v ??
          _$StudentGuardianLinks._(
            guardians: guardians.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'guardians';
        guardians.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'StudentGuardianLinks', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
