// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_level_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GradeLevelStatus _$ACTIVE = const GradeLevelStatus._('ACTIVE');
const GradeLevelStatus _$INACTIVE = const GradeLevelStatus._('INACTIVE');

GradeLevelStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'INACTIVE':
      return _$INACTIVE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GradeLevelStatus> _$values =
    BuiltSet<GradeLevelStatus>(const <GradeLevelStatus>[
  _$ACTIVE,
  _$INACTIVE,
]);

class _$GradeLevelStatusMeta {
  const _$GradeLevelStatusMeta();
  GradeLevelStatus get ACTIVE => _$ACTIVE;
  GradeLevelStatus get INACTIVE => _$INACTIVE;
  GradeLevelStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<GradeLevelStatus> get values => _$values;
}

abstract class _$GradeLevelStatusMixin {
  // ignore: non_constant_identifier_names
  _$GradeLevelStatusMeta get GradeLevelStatus => const _$GradeLevelStatusMeta();
}

Serializer<GradeLevelStatus> _$gradeLevelStatusSerializer =
    _$GradeLevelStatusSerializer();

class _$GradeLevelStatusSerializer
    implements PrimitiveSerializer<GradeLevelStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };

  @override
  final Iterable<Type> types = const <Type>[GradeLevelStatus];
  @override
  final String wireName = 'GradeLevelStatus';

  @override
  Object serialize(Serializers serializers, GradeLevelStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GradeLevelStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GradeLevelStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
