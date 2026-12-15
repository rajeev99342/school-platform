//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'announcement_create.g.dart';

/// AnnouncementCreate
///
/// Properties:
/// * [title] 
/// * [body] 
/// * [audienceType] 
/// * [targetSectionIds] 
/// * [publishAt] 
/// * [expiresAt] 
@BuiltValue(instantiable: false)
abstract class AnnouncementCreate  {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'body')
  String get body;

  @BuiltValueField(wireName: r'audienceType')
  AnnouncementCreateAudienceTypeEnum get audienceType;
  // enum audienceTypeEnum {  SCHOOL,  SECTION,  TEACHERS,  PARENTS,  STUDENTS,  };

  @BuiltValueField(wireName: r'targetSectionIds')
  BuiltList<String>? get targetSectionIds;

  @BuiltValueField(wireName: r'publishAt')
  DateTime? get publishAt;

  @BuiltValueField(wireName: r'expiresAt')
  DateTime? get expiresAt;

  @BuiltValueSerializer(custom: true)
  static Serializer<AnnouncementCreate> get serializer => _$AnnouncementCreateSerializer();
}

class _$AnnouncementCreateSerializer implements PrimitiveSerializer<AnnouncementCreate> {
  @override
  final Iterable<Type> types = const [AnnouncementCreate];

  @override
  final String wireName = r'AnnouncementCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AnnouncementCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'body';
    yield serializers.serialize(
      object.body,
      specifiedType: const FullType(String),
    );
    yield r'audienceType';
    yield serializers.serialize(
      object.audienceType,
      specifiedType: const FullType(AnnouncementCreateAudienceTypeEnum),
    );
    if (object.targetSectionIds != null) {
      yield r'targetSectionIds';
      yield serializers.serialize(
        object.targetSectionIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.publishAt != null) {
      yield r'publishAt';
      yield serializers.serialize(
        object.publishAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.expiresAt != null) {
      yield r'expiresAt';
      yield serializers.serialize(
        object.expiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AnnouncementCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  AnnouncementCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($AnnouncementCreate)) as $AnnouncementCreate;
  }
}


/// a concrete implementation of [AnnouncementCreate], since [AnnouncementCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $AnnouncementCreate implements AnnouncementCreate, Built<$AnnouncementCreate, $AnnouncementCreateBuilder> {
  $AnnouncementCreate._();

  factory $AnnouncementCreate([void Function($AnnouncementCreateBuilder)? updates]) = _$$AnnouncementCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($AnnouncementCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$AnnouncementCreate> get serializer => _$$AnnouncementCreateSerializer();
}

class _$$AnnouncementCreateSerializer implements PrimitiveSerializer<$AnnouncementCreate> {
  @override
  final Iterable<Type> types = const [$AnnouncementCreate, _$$AnnouncementCreate];

  @override
  final String wireName = r'$AnnouncementCreate';

  @override
  Object serialize(
    Serializers serializers,
    $AnnouncementCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(AnnouncementCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnnouncementCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'body':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.body = valueDes;
          break;
        case r'audienceType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AnnouncementCreateAudienceTypeEnum),
          ) as AnnouncementCreateAudienceTypeEnum;
          result.audienceType = valueDes;
          break;
        case r'targetSectionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.targetSectionIds.replace(valueDes);
          break;
        case r'publishAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.publishAt = valueDes;
          break;
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $AnnouncementCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $AnnouncementCreateBuilder();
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

class AnnouncementCreateAudienceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SCHOOL')
  static const AnnouncementCreateAudienceTypeEnum SCHOOL = _$announcementCreateAudienceTypeEnum_SCHOOL;
  @BuiltValueEnumConst(wireName: r'SECTION')
  static const AnnouncementCreateAudienceTypeEnum SECTION = _$announcementCreateAudienceTypeEnum_SECTION;
  @BuiltValueEnumConst(wireName: r'TEACHERS')
  static const AnnouncementCreateAudienceTypeEnum TEACHERS = _$announcementCreateAudienceTypeEnum_TEACHERS;
  @BuiltValueEnumConst(wireName: r'PARENTS')
  static const AnnouncementCreateAudienceTypeEnum PARENTS = _$announcementCreateAudienceTypeEnum_PARENTS;
  @BuiltValueEnumConst(wireName: r'STUDENTS')
  static const AnnouncementCreateAudienceTypeEnum STUDENTS = _$announcementCreateAudienceTypeEnum_STUDENTS;

  static Serializer<AnnouncementCreateAudienceTypeEnum> get serializer => _$announcementCreateAudienceTypeEnumSerializer;

  const AnnouncementCreateAudienceTypeEnum._(String name): super(name);

  static BuiltSet<AnnouncementCreateAudienceTypeEnum> get values => _$announcementCreateAudienceTypeEnumValues;
  static AnnouncementCreateAudienceTypeEnum valueOf(String name) => _$announcementCreateAudienceTypeEnumValueOf(name);
}

