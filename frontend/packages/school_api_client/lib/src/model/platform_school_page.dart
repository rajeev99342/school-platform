//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:school_api_client/src/model/platform_school.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'platform_school_page.g.dart';

/// PlatformSchoolPage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class PlatformSchoolPage implements Built<PlatformSchoolPage, PlatformSchoolPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<PlatformSchool> get items;

  @BuiltValueField(wireName: r'page')
  PageMeta get page;

  PlatformSchoolPage._();

  factory PlatformSchoolPage([void updates(PlatformSchoolPageBuilder b)]) = _$PlatformSchoolPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PlatformSchoolPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PlatformSchoolPage> get serializer => _$PlatformSchoolPageSerializer();
}

class _$PlatformSchoolPageSerializer implements PrimitiveSerializer<PlatformSchoolPage> {
  @override
  final Iterable<Type> types = const [PlatformSchoolPage, _$PlatformSchoolPage];

  @override
  final String wireName = r'PlatformSchoolPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PlatformSchoolPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(PlatformSchool)]),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(PageMeta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PlatformSchoolPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PlatformSchoolPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PlatformSchool)]),
          ) as BuiltList<PlatformSchool>;
          result.items.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PageMeta),
          ) as PageMeta;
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
  PlatformSchoolPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PlatformSchoolPageBuilder();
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


