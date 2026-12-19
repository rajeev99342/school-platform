//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_patch.g.dart';

/// JSON merge patch of a section; send only the fields to change, plus `version`. The generated Dart client cannot send an explicit JSON null, so an explicit null returns 400 VALIDATION_FAILED; send `capacity: 0` to clear the capacity. `id`, `schoolId`, `academicYearId`, `gradeLevelId` and `status` are read-only and return 400 VALIDATION_FAILED with a fieldErrors entry (use archiveSection to archive); any other unknown field is ignored.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [capacity] - 1..200 sets the advisory capacity; 0 clears it.
/// * [campusId] - Move the section to another ACTIVE campus of the school.
@BuiltValue()
abstract class SectionPatch implements Built<SectionPatch, SectionPatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// 1..200 sets the advisory capacity; 0 clears it.
  @BuiltValueField(wireName: r'capacity')
  int? get capacity;

  /// Move the section to another ACTIVE campus of the school.
  @BuiltValueField(wireName: r'campusId')
  int? get campusId;

  SectionPatch._();

  factory SectionPatch([void updates(SectionPatchBuilder b)]) = _$SectionPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionPatch> get serializer => _$SectionPatchSerializer();
}

class _$SectionPatchSerializer implements PrimitiveSerializer<SectionPatch> {
  @override
  final Iterable<Type> types = const [SectionPatch, _$SectionPatch];

  @override
  final String wireName = r'SectionPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionPatch object, {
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
    if (object.capacity != null) {
      yield r'capacity';
      yield serializers.serialize(
        object.capacity,
        specifiedType: const FullType(int),
      );
    }
    if (object.campusId != null) {
      yield r'campusId';
      yield serializers.serialize(
        object.campusId,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SectionPatchBuilder result,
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
        case r'capacity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.capacity = valueDes;
          break;
        case r'campusId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.campusId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionPatchBuilder();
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


