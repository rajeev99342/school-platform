// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_profile_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchoolProfilePatch extends SchoolProfilePatch {
  @override
  final String? name;
  @override
  final String? board;
  @override
  final String? timezone;
  @override
  final String? defaultLanguage;

  factory _$SchoolProfilePatch(
          [void Function(SchoolProfilePatchBuilder)? updates]) =>
      (SchoolProfilePatchBuilder()..update(updates))._build();

  _$SchoolProfilePatch._(
      {this.name, this.board, this.timezone, this.defaultLanguage})
      : super._();
  @override
  SchoolProfilePatch rebuild(
          void Function(SchoolProfilePatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SchoolProfilePatchBuilder toBuilder() =>
      SchoolProfilePatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchoolProfilePatch &&
        name == other.name &&
        board == other.board &&
        timezone == other.timezone &&
        defaultLanguage == other.defaultLanguage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, board.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, defaultLanguage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchoolProfilePatch')
          ..add('name', name)
          ..add('board', board)
          ..add('timezone', timezone)
          ..add('defaultLanguage', defaultLanguage))
        .toString();
  }
}

class SchoolProfilePatchBuilder
    implements Builder<SchoolProfilePatch, SchoolProfilePatchBuilder> {
  _$SchoolProfilePatch? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _board;
  String? get board => _$this._board;
  set board(String? board) => _$this._board = board;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  String? _defaultLanguage;
  String? get defaultLanguage => _$this._defaultLanguage;
  set defaultLanguage(String? defaultLanguage) =>
      _$this._defaultLanguage = defaultLanguage;

  SchoolProfilePatchBuilder() {
    SchoolProfilePatch._defaults(this);
  }

  SchoolProfilePatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _board = $v.board;
      _timezone = $v.timezone;
      _defaultLanguage = $v.defaultLanguage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchoolProfilePatch other) {
    _$v = other as _$SchoolProfilePatch;
  }

  @override
  void update(void Function(SchoolProfilePatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchoolProfilePatch build() => _build();

  _$SchoolProfilePatch _build() {
    final _$result = _$v ??
        _$SchoolProfilePatch._(
          name: name,
          board: board,
          timezone: timezone,
          defaultLanguage: defaultLanguage,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
