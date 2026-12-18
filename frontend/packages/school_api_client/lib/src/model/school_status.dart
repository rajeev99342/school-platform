//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_status.g.dart';

/// School lifecycle status. Always ACTIVE in responses to school-scoped operations, because the X-School-Id check refuses suspended and closed schools (ADR-019). Platform operations (ADR-028) return any status.
class SchoolStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const SchoolStatus ACTIVE = _$ACTIVE;
  @BuiltValueEnumConst(wireName: r'SUSPENDED')
  static const SchoolStatus SUSPENDED = _$SUSPENDED;
  @BuiltValueEnumConst(wireName: r'CLOSED')
  static const SchoolStatus CLOSED = _$CLOSED;

  static Serializer<SchoolStatus> get serializer => _$schoolStatusSerializer;

  const SchoolStatus._(String name): super(name);

  static BuiltSet<SchoolStatus> get values => _$values;
  static SchoolStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SchoolStatusMixin = Object with _$SchoolStatusMixin;

