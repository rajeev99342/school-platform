//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_create.g.dart';

/// Unknown fields are ignored; schoolId is never accepted as tenant authority. The year, grade and campus must belong to the selected school. Names are not trimmed: leading or trailing whitespace returns 400 VALIDATION_FAILED.
///
/// Properties:
/// * [academicYearId] - A non-ARCHIVED year; immutable after creation.
/// * [gradeLevelId] - An ACTIVE grade level; immutable after creation.
/// * [campusId] - An ACTIVE campus.
/// * [name] - Unique within the year and grade, case-insensitively (for example \"A\").
/// * [capacity] - Advisory seat count; omit for none. Enforced by enrollment later (M2-05).
@BuiltValue()
abstract class SectionCreate implements Built<SectionCreate, SectionCreateBuilder> {
  /// A non-ARCHIVED year; immutable after creation.
  @BuiltValueField(wireName: r'academicYearId')
  int get academicYearId;

  /// An ACTIVE grade level; immutable after creation.
  @BuiltValueField(wireName: r'gradeLevelId')
  int get gradeLevelId;

  /// An ACTIVE campus.
  @BuiltValueField(wireName: r'campusId')
  int get campusId;

  /// Unique within the year and grade, case-insensitively (for example \"A\").
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Advisory seat count; omit for none. Enforced by enrollment later (M2-05).
  @BuiltValueField(wireName: r'capacity')
  int? get capacity;

  SectionCreate._();

  factory SectionCreate([void updates(SectionCreateBuilder b)]) = _$SectionCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionCreate> get serializer => _$SectionCreateSerializer();
}

class _$SectionCreateSerializer implements PrimitiveSerializer<SectionCreate> {
  @override
  final Iterable<Type> types = const [SectionCreate, _$SectionCreate];

  @override
  final String wireName = r'SectionCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'academicYearId';
    yield serializers.serialize(
      object.academicYearId,
      specifiedType: const FullType(int),
    );
    yield r'gradeLevelId';
    yield serializers.serialize(
      object.gradeLevelId,
      specifiedType: const FullType(int),
    );
    yield r'campusId';
    yield serializers.serialize(
      object.campusId,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.capacity != null) {
      yield r'capacity';
      yield serializers.serialize(
        object.capacity,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SectionCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.academicYearId = valueDes;
          break;
        case r'gradeLevelId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gradeLevelId = valueDes;
          break;
        case r'campusId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.campusId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionCreateBuilder();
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


