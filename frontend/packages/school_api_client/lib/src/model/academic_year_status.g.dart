// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_year_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AcademicYearStatus _$PLANNED = const AcademicYearStatus._('PLANNED');
const AcademicYearStatus _$ACTIVE = const AcademicYearStatus._('ACTIVE');
const AcademicYearStatus _$ARCHIVED = const AcademicYearStatus._('ARCHIVED');

AcademicYearStatus _$valueOf(String name) {
  switch (name) {
    case 'PLANNED':
      return _$PLANNED;
    case 'ACTIVE':
      return _$ACTIVE;
    case 'ARCHIVED':
      return _$ARCHIVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AcademicYearStatus> _$values =
    BuiltSet<AcademicYearStatus>(const <AcademicYearStatus>[
  _$PLANNED,
  _$ACTIVE,
  _$ARCHIVED,
]);

class _$AcademicYearStatusMeta {
  const _$AcademicYearStatusMeta();
  AcademicYearStatus get PLANNED => _$PLANNED;
  AcademicYearStatus get ACTIVE => _$ACTIVE;
  AcademicYearStatus get ARCHIVED => _$ARCHIVED;
  AcademicYearStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<AcademicYearStatus> get values => _$values;
}

abstract class _$AcademicYearStatusMixin {
  // ignore: non_constant_identifier_names
  _$AcademicYearStatusMeta get AcademicYearStatus =>
      const _$AcademicYearStatusMeta();
}

Serializer<AcademicYearStatus> _$academicYearStatusSerializer =
    _$AcademicYearStatusSerializer();

class _$AcademicYearStatusSerializer
    implements PrimitiveSerializer<AcademicYearStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PLANNED': 'PLANNED',
    'ACTIVE': 'ACTIVE',
    'ARCHIVED': 'ARCHIVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PLANNED': 'PLANNED',
    'ACTIVE': 'ACTIVE',
    'ARCHIVED': 'ARCHIVED',
  };

  @override
  final Iterable<Type> types = const <Type>[AcademicYearStatus];
  @override
  final String wireName = 'AcademicYearStatus';

  @override
  Object serialize(Serializers serializers, AcademicYearStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AcademicYearStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AcademicYearStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
