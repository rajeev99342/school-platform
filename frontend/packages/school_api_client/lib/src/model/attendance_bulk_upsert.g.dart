// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_bulk_upsert.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttendanceBulkUpsert extends AttendanceBulkUpsert {
  @override
  final BuiltList<AttendanceBulkUpsertRecordsInner> records;

  factory _$AttendanceBulkUpsert(
          [void Function(AttendanceBulkUpsertBuilder)? updates]) =>
      (AttendanceBulkUpsertBuilder()..update(updates))._build();

  _$AttendanceBulkUpsert._({required this.records}) : super._();
  @override
  AttendanceBulkUpsert rebuild(
          void Function(AttendanceBulkUpsertBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttendanceBulkUpsertBuilder toBuilder() =>
      AttendanceBulkUpsertBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttendanceBulkUpsert && records == other.records;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, records.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttendanceBulkUpsert')
          ..add('records', records))
        .toString();
  }
}

class AttendanceBulkUpsertBuilder
    implements Builder<AttendanceBulkUpsert, AttendanceBulkUpsertBuilder> {
  _$AttendanceBulkUpsert? _$v;

  ListBuilder<AttendanceBulkUpsertRecordsInner>? _records;
  ListBuilder<AttendanceBulkUpsertRecordsInner> get records =>
      _$this._records ??= ListBuilder<AttendanceBulkUpsertRecordsInner>();
  set records(ListBuilder<AttendanceBulkUpsertRecordsInner>? records) =>
      _$this._records = records;

  AttendanceBulkUpsertBuilder() {
    AttendanceBulkUpsert._defaults(this);
  }

  AttendanceBulkUpsertBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _records = $v.records.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttendanceBulkUpsert other) {
    _$v = other as _$AttendanceBulkUpsert;
  }

  @override
  void update(void Function(AttendanceBulkUpsertBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttendanceBulkUpsert build() => _build();

  _$AttendanceBulkUpsert _build() {
    _$AttendanceBulkUpsert _$result;
    try {
      _$result = _$v ??
          _$AttendanceBulkUpsert._(
            records: records.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'records';
        records.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AttendanceBulkUpsert', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
