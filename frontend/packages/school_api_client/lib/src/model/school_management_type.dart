//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_management_type.g.dart';

/// Management type. Closed set, enforced byte-exact by the database; adding a value needs a forward migration and a contract change (ADR-027).
class SchoolManagementType extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PRIVATE_UNAIDED')
  static const SchoolManagementType PRIVATE_UNAIDED = _$PRIVATE_UNAIDED;
  @BuiltValueEnumConst(wireName: r'PRIVATE_AIDED')
  static const SchoolManagementType PRIVATE_AIDED = _$PRIVATE_AIDED;
  @BuiltValueEnumConst(wireName: r'GOVERNMENT')
  static const SchoolManagementType GOVERNMENT = _$GOVERNMENT;
  @BuiltValueEnumConst(wireName: r'LOCAL_BODY')
  static const SchoolManagementType LOCAL_BODY = _$LOCAL_BODY;
  @BuiltValueEnumConst(wireName: r'CENTRAL_GOVERNMENT')
  static const SchoolManagementType CENTRAL_GOVERNMENT = _$CENTRAL_GOVERNMENT;
  @BuiltValueEnumConst(wireName: r'OTHER')
  static const SchoolManagementType OTHER = _$OTHER;

  static Serializer<SchoolManagementType> get serializer => _$schoolManagementTypeSerializer;

  const SchoolManagementType._(String name): super(name);

  static BuiltSet<SchoolManagementType> get values => _$values;
  static SchoolManagementType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SchoolManagementTypeMixin = Object with _$SchoolManagementTypeMixin;

