// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SchoolStatus _$ACTIVE = const SchoolStatus._('ACTIVE');
const SchoolStatus _$SUSPENDED = const SchoolStatus._('SUSPENDED');
const SchoolStatus _$CLOSED = const SchoolStatus._('CLOSED');

SchoolStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'SUSPENDED':
      return _$SUSPENDED;
    case 'CLOSED':
      return _$CLOSED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SchoolStatus> _$values =
    BuiltSet<SchoolStatus>(const <SchoolStatus>[
  _$ACTIVE,
  _$SUSPENDED,
  _$CLOSED,
]);

class _$SchoolStatusMeta {
  const _$SchoolStatusMeta();
  SchoolStatus get ACTIVE => _$ACTIVE;
  SchoolStatus get SUSPENDED => _$SUSPENDED;
  SchoolStatus get CLOSED => _$CLOSED;
  SchoolStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<SchoolStatus> get values => _$values;
}

abstract class _$SchoolStatusMixin {
  // ignore: non_constant_identifier_names
  _$SchoolStatusMeta get SchoolStatus => const _$SchoolStatusMeta();
}

Serializer<SchoolStatus> _$schoolStatusSerializer = _$SchoolStatusSerializer();

class _$SchoolStatusSerializer implements PrimitiveSerializer<SchoolStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'SUSPENDED': 'SUSPENDED',
    'CLOSED': 'CLOSED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'SUSPENDED': 'SUSPENDED',
    'CLOSED': 'CLOSED',
  };

  @override
  final Iterable<Type> types = const <Type>[SchoolStatus];
  @override
  final String wireName = 'SchoolStatus';

  @override
  Object serialize(Serializers serializers, SchoolStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SchoolStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SchoolStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
