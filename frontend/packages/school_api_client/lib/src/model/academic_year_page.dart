//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/academic_year.dart';
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'academic_year_page.g.dart';

/// AcademicYearPage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class AcademicYearPage implements Built<AcademicYearPage, AcademicYearPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<AcademicYear>? get items;

  @BuiltValueField(wireName: r'page')
  PageMeta? get page;

  AcademicYearPage._();

  factory AcademicYearPage([void updates(AcademicYearPageBuilder b)]) = _$AcademicYearPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AcademicYearPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AcademicYearPage> get serializer => _$AcademicYearPageSerializer();
}

class _$AcademicYearPageSerializer implements PrimitiveSerializer<AcademicYearPage> {
  @override
  final Iterable<Type> types = const [AcademicYearPage, _$AcademicYearPage];

  @override
  final String wireName = r'AcademicYearPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AcademicYearPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(AcademicYear)]),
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
    AcademicYearPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AcademicYearPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(AcademicYear)]),
          ) as BuiltList<AcademicYear>?;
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
  AcademicYearPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AcademicYearPageBuilder();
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


