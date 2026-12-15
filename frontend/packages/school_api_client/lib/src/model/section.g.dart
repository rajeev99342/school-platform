// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Section extends Section {
  @override
  final String? id;
  @override
  final String? status;
  @override
  final String campusId;
  @override
  final String gradeLevelId;
  @override
  final String name;
  @override
  final int? capacity;

  factory _$Section([void Function(SectionBuilder)? updates]) =>
      (SectionBuilder()..update(updates))._build();

  _$Section._(
      {this.id,
      this.status,
      required this.campusId,
      required this.gradeLevelId,
      required this.name,
      this.capacity})
      : super._();
  @override
  Section rebuild(void Function(SectionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionBuilder toBuilder() => SectionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Section &&
        id == other.id &&
        status == other.status &&
        campusId == other.campusId &&
        gradeLevelId == other.gradeLevelId &&
        name == other.name &&
        capacity == other.capacity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, gradeLevelId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, capacity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Section')
          ..add('id', id)
          ..add('status', status)
          ..add('campusId', campusId)
          ..add('gradeLevelId', gradeLevelId)
          ..add('name', name)
          ..add('capacity', capacity))
        .toString();
  }
}

class SectionBuilder
    implements Builder<Section, SectionBuilder>, SectionCreateBuilder {
  _$Section? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

  String? _campusId;
  String? get campusId => _$this._campusId;
  set campusId(covariant String? campusId) => _$this._campusId = campusId;

  String? _gradeLevelId;
  String? get gradeLevelId => _$this._gradeLevelId;
  set gradeLevelId(covariant String? gradeLevelId) =>
      _$this._gradeLevelId = gradeLevelId;

  String? _name;
  String? get name => _$this._name;
  set name(covariant String? name) => _$this._name = name;

  int? _capacity;
  int? get capacity => _$this._capacity;
  set capacity(covariant int? capacity) => _$this._capacity = capacity;

  SectionBuilder() {
    Section._defaults(this);
  }

  SectionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _status = $v.status;
      _campusId = $v.campusId;
      _gradeLevelId = $v.gradeLevelId;
      _name = $v.name;
      _capacity = $v.capacity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Section other) {
    _$v = other as _$Section;
  }

  @override
  void update(void Function(SectionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Section build() => _build();

  _$Section _build() {
    final _$result = _$v ??
        _$Section._(
          id: id,
          status: status,
          campusId: BuiltValueNullFieldError.checkNotNull(
              campusId, r'Section', 'campusId'),
          gradeLevelId: BuiltValueNullFieldError.checkNotNull(
              gradeLevelId, r'Section', 'gradeLevelId'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Section', 'name'),
          capacity: capacity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
