// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SubjectStatus _$ACTIVE = const SubjectStatus._('ACTIVE');
const SubjectStatus _$INACTIVE = const SubjectStatus._('INACTIVE');

SubjectStatus _$valueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$ACTIVE;
    case 'INACTIVE':
      return _$INACTIVE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SubjectStatus> _$values =
    BuiltSet<SubjectStatus>(const <SubjectStatus>[
  _$ACTIVE,
  _$INACTIVE,
]);

class _$SubjectStatusMeta {
  const _$SubjectStatusMeta();
  SubjectStatus get ACTIVE => _$ACTIVE;
  SubjectStatus get INACTIVE => _$INACTIVE;
  SubjectStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<SubjectStatus> get values => _$values;
}

abstract class _$SubjectStatusMixin {
  // ignore: non_constant_identifier_names
  _$SubjectStatusMeta get SubjectStatus => const _$SubjectStatusMeta();
}

Serializer<SubjectStatus> _$subjectStatusSerializer =
    _$SubjectStatusSerializer();

class _$SubjectStatusSerializer implements PrimitiveSerializer<SubjectStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
  };

  @override
  final Iterable<Type> types = const <Type>[SubjectStatus];
  @override
  final String wireName = 'SubjectStatus';

  @override
  Object serialize(Serializers serializers, SubjectStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SubjectStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SubjectStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
