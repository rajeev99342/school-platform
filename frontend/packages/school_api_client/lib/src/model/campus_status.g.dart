// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CampusStatus _$ACTIVE = const CampusStatus._('ACTIVE');
const CampusStatus _$INACTIVE = const CampusStatus._('INACTIVE');

CampusStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'INACTIVE':
      return _$INACTIVE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CampusStatus> _$values =
    BuiltSet<CampusStatus>(const <CampusStatus>[
  _$ACTIVE,
  _$INACTIVE,
]);

class _$CampusStatusMeta {
  const _$CampusStatusMeta();
  CampusStatus get ACTIVE => _$ACTIVE;
  CampusStatus get INACTIVE => _$INACTIVE;
  CampusStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<CampusStatus> get values => _$values;
}

abstract class _$CampusStatusMixin {
  // ignore: non_constant_identifier_names
  _$CampusStatusMeta get CampusStatus => const _$CampusStatusMeta();
}

Serializer<CampusStatus> _$campusStatusSerializer = _$CampusStatusSerializer();

class _$CampusStatusSerializer implements PrimitiveSerializer<CampusStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };

  @override
  final Iterable<Type> types = const <Type>[CampusStatus];
  @override
  final String wireName = 'CampusStatus';

  @override
  Object serialize(Serializers serializers, CampusStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CampusStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CampusStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
