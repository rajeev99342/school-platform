// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LeaveRequest extends LeaveRequest {
  @override
  final String? reviewerNote;
  @override
  final DateTime? reviewedAt;
  @override
  final String? id;
  @override
  final String? status;
  @override
  final String studentId;
  @override
  final Date startsOn;
  @override
  final Date endsOn;
  @override
  final String reason;

  factory _$LeaveRequest([void Function(LeaveRequestBuilder)? updates]) =>
      (LeaveRequestBuilder()..update(updates))._build();

  _$LeaveRequest._(
      {this.reviewerNote,
      this.reviewedAt,
      this.id,
      this.status,
      required this.studentId,
      required this.startsOn,
      required this.endsOn,
      required this.reason})
      : super._();
  @override
  LeaveRequest rebuild(void Function(LeaveRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LeaveRequestBuilder toBuilder() => LeaveRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LeaveRequest &&
        reviewerNote == other.reviewerNote &&
        reviewedAt == other.reviewedAt &&
        id == other.id &&
        status == other.status &&
        studentId == other.studentId &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reviewerNote.hashCode);
    _$hash = $jc(_$hash, reviewedAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LeaveRequest')
          ..add('reviewerNote', reviewerNote)
          ..add('reviewedAt', reviewedAt)
          ..add('id', id)
          ..add('status', status)
          ..add('studentId', studentId)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('reason', reason))
        .toString();
  }
}

class LeaveRequestBuilder
    implements
        Builder<LeaveRequest, LeaveRequestBuilder>,
        LeaveRequestCreateBuilder {
  _$LeaveRequest? _$v;

  String? _reviewerNote;
  String? get reviewerNote => _$this._reviewerNote;
  set reviewerNote(covariant String? reviewerNote) =>
      _$this._reviewerNote = reviewerNote;

  DateTime? _reviewedAt;
  DateTime? get reviewedAt => _$this._reviewedAt;
  set reviewedAt(covariant DateTime? reviewedAt) =>
      _$this._reviewedAt = reviewedAt;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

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

  LeaveRequestBuilder() {
    LeaveRequest._defaults(this);
  }

  LeaveRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reviewerNote = $v.reviewerNote;
      _reviewedAt = $v.reviewedAt;
      _id = $v.id;
      _status = $v.status;
      _studentId = $v.studentId;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant LeaveRequest other) {
    _$v = other as _$LeaveRequest;
  }

  @override
  void update(void Function(LeaveRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LeaveRequest build() => _build();

  _$LeaveRequest _build() {
    final _$result = _$v ??
        _$LeaveRequest._(
          reviewerNote: reviewerNote,
          reviewedAt: reviewedAt,
          id: id,
          status: status,
          studentId: BuiltValueNullFieldError.checkNotNull(
              studentId, r'LeaveRequest', 'studentId'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'LeaveRequest', 'startsOn'),
          endsOn: BuiltValueNullFieldError.checkNotNull(
              endsOn, r'LeaveRequest', 'endsOn'),
          reason: BuiltValueNullFieldError.checkNotNull(
              reason, r'LeaveRequest', 'reason'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
