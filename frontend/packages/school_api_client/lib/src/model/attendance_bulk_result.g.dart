// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_bulk_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttendanceBulkResult extends AttendanceBulkResult {
  @override
  final String? sessionId;
  @override
  final int? savedCount;
  @override
  final int? totalCount;
  @override
  final BuiltMap<String, int>? statusCounts;

  factory _$AttendanceBulkResult(
          [void Function(AttendanceBulkResultBuilder)? updates]) =>
      (AttendanceBulkResultBuilder()..update(updates))._build();

  _$AttendanceBulkResult._(
      {this.sessionId, this.savedCount, this.totalCount, this.statusCounts})
      : super._();
  @override
  AttendanceBulkResult rebuild(
          void Function(AttendanceBulkResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttendanceBulkResultBuilder toBuilder() =>
      AttendanceBulkResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttendanceBulkResult &&
        sessionId == other.sessionId &&
        savedCount == other.savedCount &&
        totalCount == other.totalCount &&
        statusCounts == other.statusCounts;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sessionId.hashCode);
    _$hash = $jc(_$hash, savedCount.hashCode);
    _$hash = $jc(_$hash, totalCount.hashCode);
    _$hash = $jc(_$hash, statusCounts.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttendanceBulkResult')
          ..add('sessionId', sessionId)
          ..add('savedCount', savedCount)
          ..add('totalCount', totalCount)
          ..add('statusCounts', statusCounts))
        .toString();
  }
}

class AttendanceBulkResultBuilder
    implements Builder<AttendanceBulkResult, AttendanceBulkResultBuilder> {
  _$AttendanceBulkResult? _$v;

  String? _sessionId;
  String? get sessionId => _$this._sessionId;
  set sessionId(String? sessionId) => _$this._sessionId = sessionId;

  int? _savedCount;
  int? get savedCount => _$this._savedCount;
  set savedCount(int? savedCount) => _$this._savedCount = savedCount;

  int? _totalCount;
  int? get totalCount => _$this._totalCount;
  set totalCount(int? totalCount) => _$this._totalCount = totalCount;

  MapBuilder<String, int>? _statusCounts;
  MapBuilder<String, int> get statusCounts =>
      _$this._statusCounts ??= MapBuilder<String, int>();
  set statusCounts(MapBuilder<String, int>? statusCounts) =>
      _$this._statusCounts = statusCounts;

  AttendanceBulkResultBuilder() {
    AttendanceBulkResult._defaults(this);
  }

  AttendanceBulkResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sessionId = $v.sessionId;
      _savedCount = $v.savedCount;
      _totalCount = $v.totalCount;
      _statusCounts = $v.statusCounts?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttendanceBulkResult other) {
    _$v = other as _$AttendanceBulkResult;
  }

  @override
  void update(void Function(AttendanceBulkResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttendanceBulkResult build() => _build();

  _$AttendanceBulkResult _build() {
    _$AttendanceBulkResult _$result;
    try {
      _$result = _$v ??
          _$AttendanceBulkResult._(
            sessionId: sessionId,
            savedCount: savedCount,
            totalCount: totalCount,
            statusCounts: _statusCounts?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'statusCounts';
        _statusCounts?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AttendanceBulkResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
