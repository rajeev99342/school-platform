//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'learning_resource_create.g.dart';

/// LearningResourceCreate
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
@BuiltValue(instantiable: false)
abstract class LearningResourceCreate  {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'academicYearId')
  int get academicYearId;

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'subjectId')
  int get subjectId;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'resourceType')
  LearningResourceCreateResourceTypeEnum get resourceType;
  // enum resourceTypeEnum {  PDF,  IMAGE,  TEXT,  LINK,  VIDEO_LINK,  };

  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'fileId')
  int? get fileId;

  @BuiltValueField(wireName: r'externalUrl')
  String? get externalUrl;

  @BuiltValueField(wireName: r'chapterLabel')
  String? get chapterLabel;

  @BuiltValueField(wireName: r'targetSectionIds')
  BuiltList<int> get targetSectionIds;

  @BuiltValueField(wireName: r'publishNow')
  bool? get publishNow;

  @BuiltValueSerializer(custom: true)
  static Serializer<LearningResourceCreate> get serializer => _$LearningResourceCreateSerializer();
}

class _$LearningResourceCreateSerializer implements PrimitiveSerializer<LearningResourceCreate> {
  @override
  final Iterable<Type> types = const [LearningResourceCreate];

  @override
  final String wireName = r'LearningResourceCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LearningResourceCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'academicYearId';
    yield serializers.serialize(
      object.academicYearId,
      specifiedType: const FullType(int),
    );
    yield r'subjectId';
    yield serializers.serialize(
      object.subjectId,
      specifiedType: const FullType(int),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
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
    if (object.publishNow != null) {
      yield r'publishNow';
      yield serializers.serialize(
        object.publishNow,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LearningResourceCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  LearningResourceCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($LearningResourceCreate)) as $LearningResourceCreate;
  }
}


/// a concrete implementation of [LearningResourceCreate], since [LearningResourceCreate] is not instantiable
@BuiltValue(instantiable: true)
abstract class $LearningResourceCreate implements LearningResourceCreate, Built<$LearningResourceCreate, $LearningResourceCreateBuilder> {
  $LearningResourceCreate._();

  factory $LearningResourceCreate([void Function($LearningResourceCreateBuilder)? updates]) = _$$LearningResourceCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($LearningResourceCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$LearningResourceCreate> get serializer => _$$LearningResourceCreateSerializer();
}

class _$$LearningResourceCreateSerializer implements PrimitiveSerializer<$LearningResourceCreate> {
  @override
  final Iterable<Type> types = const [$LearningResourceCreate, _$$LearningResourceCreate];

  @override
  final String wireName = r'$LearningResourceCreate';

  @override
  Object serialize(
    Serializers serializers,
    $LearningResourceCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(LearningResourceCreate))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LearningResourceCreateBuilder result,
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
        case r'subjectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.subjectId = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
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
        case r'publishNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.publishNow = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $LearningResourceCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $LearningResourceCreateBuilder();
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

class LearningResourceCreateResourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PDF')
  static const LearningResourceCreateResourceTypeEnum PDF = _$learningResourceCreateResourceTypeEnum_PDF;
  @BuiltValueEnumConst(wireName: r'IMAGE')
  static const LearningResourceCreateResourceTypeEnum IMAGE = _$learningResourceCreateResourceTypeEnum_IMAGE;
  @BuiltValueEnumConst(wireName: r'TEXT')
  static const LearningResourceCreateResourceTypeEnum TEXT = _$learningResourceCreateResourceTypeEnum_TEXT;
  @BuiltValueEnumConst(wireName: r'LINK')
  static const LearningResourceCreateResourceTypeEnum LINK = _$learningResourceCreateResourceTypeEnum_LINK;
  @BuiltValueEnumConst(wireName: r'VIDEO_LINK')
  static const LearningResourceCreateResourceTypeEnum VIDEO_LINK = _$learningResourceCreateResourceTypeEnum_VIDEO_LINK;

  static Serializer<LearningResourceCreateResourceTypeEnum> get serializer => _$learningResourceCreateResourceTypeEnumSerializer;

  const LearningResourceCreateResourceTypeEnum._(String name): super(name);

  static BuiltSet<LearningResourceCreateResourceTypeEnum> get values => _$learningResourceCreateResourceTypeEnumValues;
  static LearningResourceCreateResourceTypeEnum valueOf(String name) => _$learningResourceCreateResourceTypeEnumValueOf(name);
}

