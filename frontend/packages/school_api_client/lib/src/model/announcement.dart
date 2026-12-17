//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/announcement_create.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'announcement.g.dart';

/// Announcement
///
/// Properties:
/// * [title] 
/// * [body] 
/// * [audienceType] 
/// * [targetSectionIds] 
/// * [publishAt] 
/// * [expiresAt] 
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
@BuiltValue()
abstract class Announcement implements AnnouncementCreate, Built<Announcement, AnnouncementBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'status')
  String? get status;

  Announcement._();

  factory Announcement([void updates(AnnouncementBuilder b)]) = _$Announcement;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AnnouncementBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Announcement> get serializer => _$AnnouncementSerializer();
}

class _$AnnouncementSerializer implements PrimitiveSerializer<Announcement> {
  @override
  final Iterable<Type> types = const [Announcement, _$Announcement];

  @override
  final String wireName = r'Announcement';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Announcement object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.targetSectionIds != null) {
      yield r'targetSectionIds';
      yield serializers.serialize(
        object.targetSectionIds,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.publishAt != null) {
      yield r'publishAt';
      yield serializers.serialize(
        object.publishAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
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
    if (object.expiresAt != null) {
      yield r'expiresAt';
      yield serializers.serialize(
        object.expiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Announcement object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnnouncementBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'targetSectionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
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
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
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
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expiresAt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Announcement deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AnnouncementBuilder();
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


class AnnouncementAudienceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SCHOOL')
  static const AnnouncementAudienceTypeEnum SCHOOL = _$announcementAudienceTypeEnum_SCHOOL;
  @BuiltValueEnumConst(wireName: r'SECTION')
  static const AnnouncementAudienceTypeEnum SECTION = _$announcementAudienceTypeEnum_SECTION;
  @BuiltValueEnumConst(wireName: r'TEACHERS')
  static const AnnouncementAudienceTypeEnum TEACHERS = _$announcementAudienceTypeEnum_TEACHERS;
  @BuiltValueEnumConst(wireName: r'PARENTS')
  static const AnnouncementAudienceTypeEnum PARENTS = _$announcementAudienceTypeEnum_PARENTS;
  @BuiltValueEnumConst(wireName: r'STUDENTS')
  static const AnnouncementAudienceTypeEnum STUDENTS = _$announcementAudienceTypeEnum_STUDENTS;

  static Serializer<AnnouncementAudienceTypeEnum> get serializer => _$announcementAudienceTypeEnumSerializer;

  const AnnouncementAudienceTypeEnum._(String name): super(name);

  static BuiltSet<AnnouncementAudienceTypeEnum> get values => _$announcementAudienceTypeEnumValues;
  static AnnouncementAudienceTypeEnum valueOf(String name) => _$announcementAudienceTypeEnumValueOf(name);
}

