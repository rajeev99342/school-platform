// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class LeaveRequestCreateBuilder {
  void replace(LeaveRequestCreate other);
  void update(void Function(LeaveRequestCreateBuilder) updates);
  String? get studentId;
  set studentId(String? studentId);

  Date? get startsOn;
  set startsOn(Date? startsOn);

  Date? get endsOn;
  set endsOn(Date? endsOn);

  String? get reason;
  set reason(String? reason);
}

class _$$LeaveRequestCreate extends $LeaveRequestCreate {
  @override
  final String studentId;
  @override
  final Date startsOn;
  @override
  final Date endsOn;
  @override
  final String reason;

  factory _$$LeaveRequestCreate(
          [void Function($LeaveRequestCreateBuilder)? updates]) =>
      ($LeaveRequestCreateBuilder()..update(updates))._build();

  _$$LeaveRequestCreate._(
      {required this.studentId,
      required this.startsOn,
      required this.endsOn,
      required this.reason})
      : super._();
  @override
  $LeaveRequestCreate rebuild(
          void Function($LeaveRequestCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $LeaveRequestCreateBuilder toBuilder() =>
      $LeaveRequestCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $LeaveRequestCreate &&
        studentId == other.studentId &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$LeaveRequestCreate')
          ..add('studentId', studentId)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('reason', reason))
        .toString();
  }
}

class $LeaveRequestCreateBuilder
    implements
        Builder<$LeaveRequestCreate, $LeaveRequestCreateBuilder>,
        LeaveRequestCreateBuilder {
  _$$LeaveRequestCreate? _$v;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(covariant String? studentId) => _$this._studentId = studentId;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(covariant Date? startsOn) => _$this._startsOn = startsOn;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(covariant Date? endsOn) => _$this._endsOn = endsOn;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(covariant String? reason) => _$this._reason = reason;

  $LeaveRequestCreateBuilder() {
    $LeaveRequestCreate._defaults(this);
  }

  $LeaveRequestCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _studentId = $v.studentId;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $LeaveRequestCreate other) {
    _$v = other as _$$LeaveRequestCreate;
  }

  @override
  void update(void Function($LeaveRequestCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $LeaveRequestCreate build() => _build();

  _$$LeaveRequestCreate _build() {
    final _$result = _$v ??
        _$$LeaveRequestCreate._(
          studentId: BuiltValueNullFieldError.checkNotNull(
              studentId, r'$LeaveRequestCreate', 'studentId'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'$LeaveRequestCreate', 'startsOn'),
          endsOn: BuiltValueNullFieldError.checkNotNull(
              endsOn, r'$LeaveRequestCreate', 'endsOn'),
          reason: BuiltValueNullFieldError.checkNotNull(
              reason, r'$LeaveRequestCreate', 'reason'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
