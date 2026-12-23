// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_management_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SchoolManagementType _$PRIVATE_UNAIDED =
    const SchoolManagementType._('PRIVATE_UNAIDED');
const SchoolManagementType _$PRIVATE_AIDED =
    const SchoolManagementType._('PRIVATE_AIDED');
const SchoolManagementType _$GOVERNMENT =
    const SchoolManagementType._('GOVERNMENT');
const SchoolManagementType _$LOCAL_BODY =
    const SchoolManagementType._('LOCAL_BODY');
const SchoolManagementType _$CENTRAL_GOVERNMENT =
    const SchoolManagementType._('CENTRAL_GOVERNMENT');
const SchoolManagementType _$OTHER = const SchoolManagementType._('OTHER');

SchoolManagementType _$valueOf(String name) {
  switch (name) {
    case 'PRIVATE_UNAIDED':
      return _$PRIVATE_UNAIDED;
    case 'PRIVATE_AIDED':
      return _$PRIVATE_AIDED;
    case 'GOVERNMENT':
      return _$GOVERNMENT;
    case 'LOCAL_BODY':
      return _$LOCAL_BODY;
    case 'CENTRAL_GOVERNMENT':
      return _$CENTRAL_GOVERNMENT;
    case 'OTHER':
      return _$OTHER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SchoolManagementType> _$values =
    BuiltSet<SchoolManagementType>(const <SchoolManagementType>[
  _$PRIVATE_UNAIDED,
  _$PRIVATE_AIDED,
  _$GOVERNMENT,
  _$LOCAL_BODY,
  _$CENTRAL_GOVERNMENT,
  _$OTHER,
]);

class _$SchoolManagementTypeMeta {
  const _$SchoolManagementTypeMeta();
  SchoolManagementType get PRIVATE_UNAIDED => _$PRIVATE_UNAIDED;
  SchoolManagementType get PRIVATE_AIDED => _$PRIVATE_AIDED;
  SchoolManagementType get GOVERNMENT => _$GOVERNMENT;
  SchoolManagementType get LOCAL_BODY => _$LOCAL_BODY;
  SchoolManagementType get CENTRAL_GOVERNMENT => _$CENTRAL_GOVERNMENT;
  SchoolManagementType get OTHER => _$OTHER;
  SchoolManagementType valueOf(String name) => _$valueOf(name);
  BuiltSet<SchoolManagementType> get values => _$values;
}

abstract class _$SchoolManagementTypeMixin {
  // ignore: non_constant_identifier_names
  _$SchoolManagementTypeMeta get SchoolManagementType =>
      const _$SchoolManagementTypeMeta();
}

Serializer<SchoolManagementType> _$schoolManagementTypeSerializer =
    _$SchoolManagementTypeSerializer();

class _$SchoolManagementTypeSerializer
    implements PrimitiveSerializer<SchoolManagementType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PRIVATE_UNAIDED': 'PRIVATE_UNAIDED',
    'PRIVATE_AIDED': 'PRIVATE_AIDED',
    'GOVERNMENT': 'GOVERNMENT',
    'LOCAL_BODY': 'LOCAL_BODY',
    'CENTRAL_GOVERNMENT': 'CENTRAL_GOVERNMENT',
    'OTHER': 'OTHER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PRIVATE_UNAIDED': 'PRIVATE_UNAIDED',
    'PRIVATE_AIDED': 'PRIVATE_AIDED',
    'GOVERNMENT': 'GOVERNMENT',
    'LOCAL_BODY': 'LOCAL_BODY',
    'CENTRAL_GOVERNMENT': 'CENTRAL_GOVERNMENT',
    'OTHER': 'OTHER',
  };

  @override
  final Iterable<Type> types = const <Type>[SchoolManagementType];
  @override
  final String wireName = 'SchoolManagementType';

  @override
  Object serialize(Serializers serializers, SchoolManagementType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SchoolManagementType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SchoolManagementType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
