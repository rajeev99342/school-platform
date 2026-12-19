//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'campus_status.g.dart';

/// Campuses are never deleted; INACTIVE replaces deletion (ADR-027).
class CampusStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const CampusStatus ACTIVE = _$ACTIVE;
  @BuiltValueEnumConst(wireName: r'INACTIVE')
  static const CampusStatus INACTIVE = _$INACTIVE;

  static Serializer<CampusStatus> get serializer => _$campusStatusSerializer;

  const CampusStatus._(String name): super(name);

  static BuiltSet<CampusStatus> get values => _$values;
  static CampusStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class CampusStatusMixin = Object with _$CampusStatusMixin;

