//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/learning_resource_create.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'learning_resource.g.dart';

/// LearningResource
///
/// Properties:
/// * [academicYearId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [subjectId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [title] 
/// * [description] 
/// * [resourceType] 
/// * [fileId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [externalUrl] 
/// * [chapterLabel] 
/// * [targetSectionIds] 
/// * [publishNow] 
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [uploadedBy] 
/// * [createdAt] 
@BuiltValue()
abstract class LearningResource implements LearningResourceCreate, Built<LearningResource, LearningResourceBuilder> {
  @BuiltValueField(wireName: r'createdAt')
  DateTime? get createdAt;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'uploadedBy')
  String? get uploadedBy;

  @BuiltValueField(wireName: r'status')
  String? get status;

  LearningResource._();

  factory LearningResource([void updates(LearningResourceBuilder b)]) = _$LearningResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LearningResourceBuilder b) => b
      ..publishNow = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<LearningResource> get serializer => _$LearningResourceSerializer();
}

class _$LearningResourceSerializer implements PrimitiveSerializer<LearningResource> {
  @override
  final Iterable<Type> types = const [LearningResource, _$LearningResource];

  @override
  final String wireName = r'LearningResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LearningResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.externalUrl != null) {
      yield r'externalUrl';
      yield serializers.serialize(
        object.externalUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.chapterLabel != null) {
      yield r'chapterLabel';
      yield serializers.serialize(
        object.chapterLabel,
        specifiedType: const FullType(String),
      );
    }
    yield r'targetSectionIds';
    yield serializers.serialize(
      object.targetSectionIds,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
    yield r'academicYearId';
    yield serializers.serialize(
      object.academicYearId,
      specifiedType: const FullType(int),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.publishNow != null) {
      yield r'publishNow';
      yield serializers.serialize(
        object.publishNow,
        specifiedType: const FullType(bool),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'subjectId';
    yield serializers.serialize(
      object.subjectId,
      specifiedType: const FullType(int),
    );
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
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
    if (object.uploadedBy != null) {
      yield r'uploadedBy';
      yield serializers.serialize(
        object.uploadedBy,
        specifiedType: const FullType(String),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(String),
      );
    }
    yield r'resourceType';
    yield serializers.serialize(
      object.resourceType,
      specifiedType: const FullType(LearningResourceCreateResourceTypeEnum),
    );
    if (object.fileId != null) {
      yield r'fileId';
      yield serializers.serialize(
        object.fileId,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LearningResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LearningResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'externalUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.externalUrl = valueDes;
          break;
        case r'chapterLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.chapterLabel = valueDes;
          break;
        case r'targetSectionIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.targetSectionIds.replace(valueDes);
          break;
        case r'academicYearId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.academicYearId = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'publishNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.publishNow = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.subjectId = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'uploadedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uploadedBy = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        case r'resourceType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LearningResourceCreateResourceTypeEnum),
          ) as LearningResourceCreateResourceTypeEnum;
          result.resourceType = valueDes;
          break;
        case r'fileId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.fileId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LearningResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LearningResourceBuilder();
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


class LearningResourceResourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PDF')
  static const LearningResourceResourceTypeEnum PDF = _$learningResourceResourceTypeEnum_PDF;
  @BuiltValueEnumConst(wireName: r'IMAGE')
  static const LearningResourceResourceTypeEnum IMAGE = _$learningResourceResourceTypeEnum_IMAGE;
  @BuiltValueEnumConst(wireName: r'TEXT')
  static const LearningResourceResourceTypeEnum TEXT = _$learningResourceResourceTypeEnum_TEXT;
  @BuiltValueEnumConst(wireName: r'LINK')
  static const LearningResourceResourceTypeEnum LINK = _$learningResourceResourceTypeEnum_LINK;
  @BuiltValueEnumConst(wireName: r'VIDEO_LINK')
  static const LearningResourceResourceTypeEnum VIDEO_LINK = _$learningResourceResourceTypeEnum_VIDEO_LINK;

  static Serializer<LearningResourceResourceTypeEnum> get serializer => _$learningResourceResourceTypeEnumSerializer;

  const LearningResourceResourceTypeEnum._(String name): super(name);

  static BuiltSet<LearningResourceResourceTypeEnum> get values => _$learningResourceResourceTypeEnumValues;
  static LearningResourceResourceTypeEnum valueOf(String name) => _$learningResourceResourceTypeEnumValueOf(name);
}

