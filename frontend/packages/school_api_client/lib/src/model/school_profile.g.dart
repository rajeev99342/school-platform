// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_profile.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchoolProfile extends SchoolProfile {
  @override
  final String? id;
  @override
  final String? code;
  @override
  final String? name;
  @override
  final String? board;
  @override
  final String? timezone;
  @override
  final String? defaultLanguage;
  @override
  final String? status;

  factory _$SchoolProfile([void Function(SchoolProfileBuilder)? updates]) =>
      (SchoolProfileBuilder()..update(updates))._build();

  _$SchoolProfile._(
      {this.id,
      this.code,
      this.name,
      this.board,
      this.timezone,
      this.defaultLanguage,
      this.status})
      : super._();
  @override
  SchoolProfile rebuild(void Function(SchoolProfileBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SchoolProfileBuilder toBuilder() => SchoolProfileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchoolProfile &&
        id == other.id &&
        code == other.code &&
        name == other.name &&
        board == other.board &&
        timezone == other.timezone &&
        defaultLanguage == other.defaultLanguage &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, board.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, defaultLanguage.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchoolProfile')
          ..add('id', id)
          ..add('code', code)
          ..add('name', name)
          ..add('board', board)
          ..add('timezone', timezone)
          ..add('defaultLanguage', defaultLanguage)
          ..add('status', status))
        .toString();
  }
}

class SchoolProfileBuilder
    implements Builder<SchoolProfile, SchoolProfileBuilder> {
  _$SchoolProfile? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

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

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  SchoolProfileBuilder() {
    SchoolProfile._defaults(this);
  }

  SchoolProfileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _name = $v.name;
      _board = $v.board;
      _timezone = $v.timezone;
      _defaultLanguage = $v.defaultLanguage;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchoolProfile other) {
    _$v = other as _$SchoolProfile;
  }

  @override
  void update(void Function(SchoolProfileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchoolProfile build() => _build();

  _$SchoolProfile _build() {
    final _$result = _$v ??
        _$SchoolProfile._(
          id: id,
          code: code,
          name: name,
          board: board,
          timezone: timezone,
          defaultLanguage: defaultLanguage,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
