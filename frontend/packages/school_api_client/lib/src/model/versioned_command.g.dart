// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'versioned_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$VersionedCommand extends VersionedCommand {
  @override
  final int version;

  factory _$VersionedCommand(
          [void Function(VersionedCommandBuilder)? updates]) =>
      (VersionedCommandBuilder()..update(updates))._build();

  _$VersionedCommand._({required this.version}) : super._();
  @override
  VersionedCommand rebuild(void Function(VersionedCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  VersionedCommandBuilder toBuilder() =>
      VersionedCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VersionedCommand && version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VersionedCommand')
          ..add('version', version))
        .toString();
  }
}

class VersionedCommandBuilder
    implements Builder<VersionedCommand, VersionedCommandBuilder> {
  _$VersionedCommand? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  VersionedCommandBuilder() {
    VersionedCommand._defaults(this);
  }

  VersionedCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VersionedCommand other) {
    _$v = other as _$VersionedCommand;
  }

  @override
  void update(void Function(VersionedCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VersionedCommand build() => _build();

  _$VersionedCommand _build() {
    final _$result = _$v ??
        _$VersionedCommand._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'VersionedCommand', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
