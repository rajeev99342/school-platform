// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_guardian_links_guardians_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StudentGuardianLinksGuardiansInner
    extends StudentGuardianLinksGuardiansInner {
  @override
  final String guardianId;
  @override
  final String relationship;
  @override
  final bool? isPrimary;
  @override
  final bool? canReceiveAcademicUpdates;
  @override
  final bool? canReceiveFinancialUpdates;
  @override
  final bool? canPickUp;

  factory _$StudentGuardianLinksGuardiansInner(
          [void Function(StudentGuardianLinksGuardiansInnerBuilder)?
              updates]) =>
      (StudentGuardianLinksGuardiansInnerBuilder()..update(updates))._build();

  _$StudentGuardianLinksGuardiansInner._(
      {required this.guardianId,
      required this.relationship,
      this.isPrimary,
      this.canReceiveAcademicUpdates,
      this.canReceiveFinancialUpdates,
      this.canPickUp})
      : super._();
  @override
  StudentGuardianLinksGuardiansInner rebuild(
          void Function(StudentGuardianLinksGuardiansInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentGuardianLinksGuardiansInnerBuilder toBuilder() =>
      StudentGuardianLinksGuardiansInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentGuardianLinksGuardiansInner &&
        guardianId == other.guardianId &&
        relationship == other.relationship &&
        isPrimary == other.isPrimary &&
        canReceiveAcademicUpdates == other.canReceiveAcademicUpdates &&
        canReceiveFinancialUpdates == other.canReceiveFinancialUpdates &&
        canPickUp == other.canPickUp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, guardianId.hashCode);
    _$hash = $jc(_$hash, relationship.hashCode);
    _$hash = $jc(_$hash, isPrimary.hashCode);
    _$hash = $jc(_$hash, canReceiveAcademicUpdates.hashCode);
    _$hash = $jc(_$hash, canReceiveFinancialUpdates.hashCode);
    _$hash = $jc(_$hash, canPickUp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StudentGuardianLinksGuardiansInner')
          ..add('guardianId', guardianId)
          ..add('relationship', relationship)
          ..add('isPrimary', isPrimary)
          ..add('canReceiveAcademicUpdates', canReceiveAcademicUpdates)
          ..add('canReceiveFinancialUpdates', canReceiveFinancialUpdates)
          ..add('canPickUp', canPickUp))
        .toString();
  }
}

class StudentGuardianLinksGuardiansInnerBuilder
    implements
        Builder<StudentGuardianLinksGuardiansInner,
            StudentGuardianLinksGuardiansInnerBuilder> {
  _$StudentGuardianLinksGuardiansInner? _$v;

  String? _guardianId;
  String? get guardianId => _$this._guardianId;
  set guardianId(String? guardianId) => _$this._guardianId = guardianId;

  String? _relationship;
  String? get relationship => _$this._relationship;
  set relationship(String? relationship) => _$this._relationship = relationship;

  bool? _isPrimary;
  bool? get isPrimary => _$this._isPrimary;
  set isPrimary(bool? isPrimary) => _$this._isPrimary = isPrimary;

  bool? _canReceiveAcademicUpdates;
  bool? get canReceiveAcademicUpdates => _$this._canReceiveAcademicUpdates;
  set canReceiveAcademicUpdates(bool? canReceiveAcademicUpdates) =>
      _$this._canReceiveAcademicUpdates = canReceiveAcademicUpdates;

  bool? _canReceiveFinancialUpdates;
  bool? get canReceiveFinancialUpdates => _$this._canReceiveFinancialUpdates;
  set canReceiveFinancialUpdates(bool? canReceiveFinancialUpdates) =>
      _$this._canReceiveFinancialUpdates = canReceiveFinancialUpdates;

  bool? _canPickUp;
  bool? get canPickUp => _$this._canPickUp;
  set canPickUp(bool? canPickUp) => _$this._canPickUp = canPickUp;

  StudentGuardianLinksGuardiansInnerBuilder() {
    StudentGuardianLinksGuardiansInner._defaults(this);
  }

  StudentGuardianLinksGuardiansInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _guardianId = $v.guardianId;
      _relationship = $v.relationship;
      _isPrimary = $v.isPrimary;
      _canReceiveAcademicUpdates = $v.canReceiveAcademicUpdates;
      _canReceiveFinancialUpdates = $v.canReceiveFinancialUpdates;
      _canPickUp = $v.canPickUp;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentGuardianLinksGuardiansInner other) {
    _$v = other as _$StudentGuardianLinksGuardiansInner;
  }

  @override
  void update(
      void Function(StudentGuardianLinksGuardiansInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentGuardianLinksGuardiansInner build() => _build();

  _$StudentGuardianLinksGuardiansInner _build() {
    final _$result = _$v ??
        _$StudentGuardianLinksGuardiansInner._(
          guardianId: BuiltValueNullFieldError.checkNotNull(
              guardianId, r'StudentGuardianLinksGuardiansInner', 'guardianId'),
          relationship: BuiltValueNullFieldError.checkNotNull(relationship,
              r'StudentGuardianLinksGuardiansInner', 'relationship'),
          isPrimary: isPrimary,
          canReceiveAcademicUpdates: canReceiveAcademicUpdates,
          canReceiveFinancialUpdates: canReceiveFinancialUpdates,
          canPickUp: canPickUp,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
