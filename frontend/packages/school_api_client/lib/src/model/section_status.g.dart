// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SectionStatus _$ACTIVE = const SectionStatus._('ACTIVE');
const SectionStatus _$ARCHIVED = const SectionStatus._('ARCHIVED');

SectionStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'ARCHIVED':
      return _$ARCHIVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SectionStatus> _$values =
    BuiltSet<SectionStatus>(const <SectionStatus>[
  _$ACTIVE,
  _$ARCHIVED,
]);

class _$SectionStatusMeta {
  const _$SectionStatusMeta();
  SectionStatus get ACTIVE => _$ACTIVE;
  SectionStatus get ARCHIVED => _$ARCHIVED;
  SectionStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<SectionStatus> get values => _$values;
}

abstract class _$SectionStatusMixin {
  // ignore: non_constant_identifier_names
  _$SectionStatusMeta get SectionStatus => const _$SectionStatusMeta();
}

Serializer<SectionStatus> _$sectionStatusSerializer =
    _$SectionStatusSerializer();

class _$SectionStatusSerializer implements PrimitiveSerializer<SectionStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'ARCHIVED': 'ARCHIVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'ARCHIVED': 'ARCHIVED',
  };

  @override
  final Iterable<Type> types = const <Type>[SectionStatus];
  @override
  final String wireName = 'SectionStatus';

  @override
  Object serialize(Serializers serializers, SectionStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SectionStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SectionStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
