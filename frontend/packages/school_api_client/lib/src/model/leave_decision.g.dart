// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_decision.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LeaveDecisionDecisionEnum _$leaveDecisionDecisionEnum_APPROVE =
    const LeaveDecisionDecisionEnum._('APPROVE');
const LeaveDecisionDecisionEnum _$leaveDecisionDecisionEnum_REJECT =
    const LeaveDecisionDecisionEnum._('REJECT');

LeaveDecisionDecisionEnum _$leaveDecisionDecisionEnumValueOf(String name) {
  switch (name) {
    case 'APPROVE':
      return _$leaveDecisionDecisionEnum_APPROVE;
    case 'REJECT':
      return _$leaveDecisionDecisionEnum_REJECT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LeaveDecisionDecisionEnum> _$leaveDecisionDecisionEnumValues =
    BuiltSet<LeaveDecisionDecisionEnum>(const <LeaveDecisionDecisionEnum>[
  _$leaveDecisionDecisionEnum_APPROVE,
  _$leaveDecisionDecisionEnum_REJECT,
]);

Serializer<LeaveDecisionDecisionEnum> _$leaveDecisionDecisionEnumSerializer =
    _$LeaveDecisionDecisionEnumSerializer();

class _$LeaveDecisionDecisionEnumSerializer
    implements PrimitiveSerializer<LeaveDecisionDecisionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'APPROVE': 'APPROVE',
    'REJECT': 'REJECT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'APPROVE': 'APPROVE',
    'REJECT': 'REJECT',
  };

  @override
  final Iterable<Type> types = const <Type>[LeaveDecisionDecisionEnum];
  @override
  final String wireName = 'LeaveDecisionDecisionEnum';

  @override
  Object serialize(Serializers serializers, LeaveDecisionDecisionEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LeaveDecisionDecisionEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LeaveDecisionDecisionEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$LeaveDecision extends LeaveDecision {
  @override
  final LeaveDecisionDecisionEnum decision;
  @override
  final String? reviewerNote;

  factory _$LeaveDecision([void Function(LeaveDecisionBuilder)? updates]) =>
      (LeaveDecisionBuilder()..update(updates))._build();

  _$LeaveDecision._({required this.decision, this.reviewerNote}) : super._();
  @override
  LeaveDecision rebuild(void Function(LeaveDecisionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LeaveDecisionBuilder toBuilder() => LeaveDecisionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LeaveDecision &&
        decision == other.decision &&
        reviewerNote == other.reviewerNote;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, decision.hashCode);
    _$hash = $jc(_$hash, reviewerNote.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LeaveDecision')
          ..add('decision', decision)
          ..add('reviewerNote', reviewerNote))
        .toString();
  }
}

class LeaveDecisionBuilder
    implements Builder<LeaveDecision, LeaveDecisionBuilder> {
  _$LeaveDecision? _$v;

  LeaveDecisionDecisionEnum? _decision;
  LeaveDecisionDecisionEnum? get decision => _$this._decision;
  set decision(LeaveDecisionDecisionEnum? decision) =>
      _$this._decision = decision;

  String? _reviewerNote;
  String? get reviewerNote => _$this._reviewerNote;
  set reviewerNote(String? reviewerNote) => _$this._reviewerNote = reviewerNote;

  LeaveDecisionBuilder() {
    LeaveDecision._defaults(this);
  }

  LeaveDecisionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _decision = $v.decision;
      _reviewerNote = $v.reviewerNote;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LeaveDecision other) {
    _$v = other as _$LeaveDecision;
  }

  @override
  void update(void Function(LeaveDecisionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LeaveDecision build() => _build();

  _$LeaveDecision _build() {
    final _$result = _$v ??
        _$LeaveDecision._(
          decision: BuiltValueNullFieldError.checkNotNull(
              decision, r'LeaveDecision', 'decision'),
          reviewerNote: reviewerNote,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
