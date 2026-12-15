// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class SectionCreateBuilder {
  void replace(SectionCreate other);
  void update(void Function(SectionCreateBuilder) updates);
  String? get campusId;
  set campusId(String? campusId);

  String? get gradeLevelId;
  set gradeLevelId(String? gradeLevelId);

  String? get name;
  set name(String? name);

  int? get capacity;
  set capacity(int? capacity);
}

class _$$SectionCreate extends $SectionCreate {
  @override
  final String campusId;
  @override
  final String gradeLevelId;
  @override
  final String name;
  @override
  final int? capacity;

  factory _$$SectionCreate([void Function($SectionCreateBuilder)? updates]) =>
      ($SectionCreateBuilder()..update(updates))._build();

  _$$SectionCreate._(
      {required this.campusId,
      required this.gradeLevelId,
      required this.name,
      this.capacity})
      : super._();
  @override
  $SectionCreate rebuild(void Function($SectionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $SectionCreateBuilder toBuilder() => $SectionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $SectionCreate &&
        campusId == other.campusId &&
        gradeLevelId == other.gradeLevelId &&
        name == other.name &&
        capacity == other.capacity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, gradeLevelId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, capacity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$SectionCreate')
          ..add('campusId', campusId)
          ..add('gradeLevelId', gradeLevelId)
          ..add('name', name)
          ..add('capacity', capacity))
        .toString();
  }
}

class $SectionCreateBuilder
    implements
        Builder<$SectionCreate, $SectionCreateBuilder>,
        SectionCreateBuilder {
  _$$SectionCreate? _$v;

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

  $SectionCreateBuilder() {
    $SectionCreate._defaults(this);
  }

  $SectionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _campusId = $v.campusId;
      _gradeLevelId = $v.gradeLevelId;
      _name = $v.name;
      _capacity = $v.capacity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $SectionCreate other) {
    _$v = other as _$$SectionCreate;
  }

  @override
  void update(void Function($SectionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $SectionCreate build() => _build();

  _$$SectionCreate _build() {
    final _$result = _$v ??
        _$$SectionCreate._(
          campusId: BuiltValueNullFieldError.checkNotNull(
              campusId, r'$SectionCreate', 'campusId'),
          gradeLevelId: BuiltValueNullFieldError.checkNotNull(
              gradeLevelId, r'$SectionCreate', 'gradeLevelId'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'$SectionCreate', 'name'),
          capacity: capacity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
