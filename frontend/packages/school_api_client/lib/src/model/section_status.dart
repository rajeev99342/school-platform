//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_status.g.dart';

/// Sections are never deleted; ARCHIVED replaces deletion (ADR-030).
class SectionStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const SectionStatus ACTIVE = _$ACTIVE;
  @BuiltValueEnumConst(wireName: r'ARCHIVED')
  static const SectionStatus ARCHIVED = _$ARCHIVED;

  static Serializer<SectionStatus> get serializer => _$sectionStatusSerializer;

  const SectionStatus._(String name): super(name);

  static BuiltSet<SectionStatus> get values => _$values;
  static SectionStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SectionStatusMixin = Object with _$SectionStatusMixin;

