//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:school_api_client/src/model/campus.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'campus_page.g.dart';

/// CampusPage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class CampusPage implements Built<CampusPage, CampusPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<Campus> get items;

  @BuiltValueField(wireName: r'page')
  PageMeta get page;

  CampusPage._();

  factory CampusPage([void updates(CampusPageBuilder b)]) = _$CampusPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CampusPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CampusPage> get serializer => _$CampusPageSerializer();
}

class _$CampusPageSerializer implements PrimitiveSerializer<CampusPage> {
  @override
  final Iterable<Type> types = const [CampusPage, _$CampusPage];

  @override
  final String wireName = r'CampusPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CampusPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(Campus)]),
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
    CampusPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CampusPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Campus)]),
          ) as BuiltList<Campus>;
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
  CampusPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CampusPageBuilder();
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


