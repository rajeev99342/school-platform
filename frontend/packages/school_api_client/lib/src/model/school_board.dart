//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_board.g.dart';

/// Affiliation board. Closed set, enforced byte-exact by the database; adding a value needs a forward migration and a contract change (ADR-027).
class SchoolBoard extends EnumClass {

  @BuiltValueEnumConst(wireName: r'CBSE')
  static const SchoolBoard CBSE = _$CBSE;
  @BuiltValueEnumConst(wireName: r'ICSE')
  static const SchoolBoard ICSE = _$ICSE;
  @BuiltValueEnumConst(wireName: r'STATE_BOARD')
  static const SchoolBoard STATE_BOARD = _$STATE_BOARD;
  @BuiltValueEnumConst(wireName: r'IB')
  static const SchoolBoard IB = _$IB;
  @BuiltValueEnumConst(wireName: r'CAMBRIDGE')
  static const SchoolBoard CAMBRIDGE = _$CAMBRIDGE;
  @BuiltValueEnumConst(wireName: r'OTHER')
  static const SchoolBoard OTHER = _$OTHER;

  static Serializer<SchoolBoard> get serializer => _$schoolBoardSerializer;

  const SchoolBoard._(String name): super(name);

  static BuiltSet<SchoolBoard> get values => _$values;
  static SchoolBoard valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SchoolBoardMixin = Object with _$SchoolBoardMixin;

