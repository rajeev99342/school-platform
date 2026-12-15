//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:school_api_client/src/model/staff.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'staff_page.g.dart';

/// StaffPage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class StaffPage implements Built<StaffPage, StaffPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<Staff>? get items;

  @BuiltValueField(wireName: r'page')
  PageMeta? get page;

  StaffPage._();

  factory StaffPage([void updates(StaffPageBuilder b)]) = _$StaffPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StaffPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StaffPage> get serializer => _$StaffPageSerializer();
}

class _$StaffPageSerializer implements PrimitiveSerializer<StaffPage> {
  @override
  final Iterable<Type> types = const [StaffPage, _$StaffPage];

  @override
  final String wireName = r'StaffPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StaffPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(Staff)]),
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
    StaffPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StaffPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Staff)]),
          ) as BuiltList<Staff>?;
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
  StaffPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StaffPageBuilder();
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


