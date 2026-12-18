// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_board.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SchoolBoard _$CBSE = const SchoolBoard._('CBSE');
const SchoolBoard _$ICSE = const SchoolBoard._('ICSE');
const SchoolBoard _$STATE_BOARD = const SchoolBoard._('STATE_BOARD');
const SchoolBoard _$IB = const SchoolBoard._('IB');
const SchoolBoard _$CAMBRIDGE = const SchoolBoard._('CAMBRIDGE');
const SchoolBoard _$OTHER = const SchoolBoard._('OTHER');

SchoolBoard _$valueOf(String name) {
  switch (name) {
    case 'CBSE':
      return _$CBSE;
    case 'ICSE':
      return _$ICSE;
    case 'STATE_BOARD':
      return _$STATE_BOARD;
    case 'IB':
      return _$IB;
    case 'CAMBRIDGE':
      return _$CAMBRIDGE;
    case 'OTHER':
      return _$OTHER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SchoolBoard> _$values =
    BuiltSet<SchoolBoard>(const <SchoolBoard>[
  _$CBSE,
  _$ICSE,
  _$STATE_BOARD,
  _$IB,
  _$CAMBRIDGE,
  _$OTHER,
]);

class _$SchoolBoardMeta {
  const _$SchoolBoardMeta();
  SchoolBoard get CBSE => _$CBSE;
  SchoolBoard get ICSE => _$ICSE;
  SchoolBoard get STATE_BOARD => _$STATE_BOARD;
  SchoolBoard get IB => _$IB;
  SchoolBoard get CAMBRIDGE => _$CAMBRIDGE;
  SchoolBoard get OTHER => _$OTHER;
  SchoolBoard valueOf(String name) => _$valueOf(name);
  BuiltSet<SchoolBoard> get values => _$values;
}

abstract class _$SchoolBoardMixin {
  // ignore: non_constant_identifier_names
  _$SchoolBoardMeta get SchoolBoard => const _$SchoolBoardMeta();
}

Serializer<SchoolBoard> _$schoolBoardSerializer = _$SchoolBoardSerializer();

class _$SchoolBoardSerializer implements PrimitiveSerializer<SchoolBoard> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CBSE': 'CBSE',
    'ICSE': 'ICSE',
    'STATE_BOARD': 'STATE_BOARD',
    'IB': 'IB',
    'CAMBRIDGE': 'CAMBRIDGE',
    'OTHER': 'OTHER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CBSE': 'CBSE',
    'ICSE': 'ICSE',
    'STATE_BOARD': 'STATE_BOARD',
    'IB': 'IB',
    'CAMBRIDGE': 'CAMBRIDGE',
    'OTHER': 'OTHER',
  };

  @override
  final Iterable<Type> types = const <Type>[SchoolBoard];
  @override
  final String wireName = 'SchoolBoard';

  @override
  Object serialize(Serializers serializers, SchoolBoard object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SchoolBoard deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SchoolBoard.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
