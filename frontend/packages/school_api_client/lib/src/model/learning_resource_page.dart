//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/learning_resource.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'learning_resource_page.g.dart';

/// LearningResourcePage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class LearningResourcePage implements Built<LearningResourcePage, LearningResourcePageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<LearningResource>? get items;

  @BuiltValueField(wireName: r'page')
  PageMeta? get page;

  LearningResourcePage._();

  factory LearningResourcePage([void updates(LearningResourcePageBuilder b)]) = _$LearningResourcePage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LearningResourcePageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LearningResourcePage> get serializer => _$LearningResourcePageSerializer();
}

class _$LearningResourcePageSerializer implements PrimitiveSerializer<LearningResourcePage> {
  @override
  final Iterable<Type> types = const [LearningResourcePage, _$LearningResourcePage];

  @override
  final String wireName = r'LearningResourcePage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LearningResourcePage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(LearningResource)]),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(PageMeta),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LearningResourcePage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LearningResourcePageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(LearningResource)]),
          ) as BuiltList<LearningResource>?;
          if (valueDes == null) continue;
          result.items.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(PageMeta),
          ) as PageMeta?;
          if (valueDes == null) continue;
          result.page.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LearningResourcePage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LearningResourcePageBuilder();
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


