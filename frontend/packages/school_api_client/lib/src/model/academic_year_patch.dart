//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'academic_year_patch.g.dart';

/// JSON merge patch of an academic year; send only the fields to change, plus `version`. An explicit null returns 400 VALIDATION_FAILED; no field can be cleared. `id`, `schoolId`, `status` and `isCurrent` are read-only and return 400 VALIDATION_FAILED with a fieldErrors entry (use setCurrentAcademicYear and archiveAcademicYear instead); any other unknown field is ignored.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [startsOn] 
/// * [endsOn] 
@BuiltValue()
abstract class AcademicYearPatch implements Built<AcademicYearPatch, AcademicYearPatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'startsOn')
  Date? get startsOn;

  @BuiltValueField(wireName: r'endsOn')
  Date? get endsOn;

  AcademicYearPatch._();

  factory AcademicYearPatch([void updates(AcademicYearPatchBuilder b)]) = _$AcademicYearPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AcademicYearPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AcademicYearPatch> get serializer => _$AcademicYearPatchSerializer();
}

class _$AcademicYearPatchSerializer implements PrimitiveSerializer<AcademicYearPatch> {
  @override
  final Iterable<Type> types = const [AcademicYearPatch, _$AcademicYearPatch];

  @override
  final String wireName = r'AcademicYearPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AcademicYearPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.startsOn != null) {
      yield r'startsOn';
      yield serializers.serialize(
        object.startsOn,
        specifiedType: const FullType(Date),
      );
    }
    if (object.endsOn != null) {
      yield r'endsOn';
      yield serializers.serialize(
        object.endsOn,
        specifiedType: const FullType(Date),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AcademicYearPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AcademicYearPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.startsOn = valueDes;
          break;
        case r'endsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.endsOn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AcademicYearPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AcademicYearPatchBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


