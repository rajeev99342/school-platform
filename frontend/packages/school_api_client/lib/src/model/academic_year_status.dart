//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'academic_year_status.g.dart';

/// PLANNED on creation; ACTIVE once the year has been made current; ARCHIVED is read-only and can never be current. Years are never deleted (ADR-030).
class AcademicYearStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PLANNED')
  static const AcademicYearStatus PLANNED = _$PLANNED;
  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const AcademicYearStatus ACTIVE = _$ACTIVE;
  @BuiltValueEnumConst(wireName: r'ARCHIVED')
  static const AcademicYearStatus ARCHIVED = _$ARCHIVED;

  static Serializer<AcademicYearStatus> get serializer => _$academicYearStatusSerializer;

  const AcademicYearStatus._(String name): super(name);

  static BuiltSet<AcademicYearStatus> get values => _$values;
  static AcademicYearStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AcademicYearStatusMixin = Object with _$AcademicYearStatusMixin;

