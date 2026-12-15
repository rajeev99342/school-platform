//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:school_api_client/src/model/page_meta.dart';
import 'package:school_api_client/src/model/student.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_page.g.dart';

/// StudentPage
///
/// Properties:
/// * [items] 
/// * [page] 
@BuiltValue()
abstract class StudentPage implements Built<StudentPage, StudentPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<Student>? get items;

  @BuiltValueField(wireName: r'page')
  PageMeta? get page;

  StudentPage._();

  factory StudentPage([void updates(StudentPageBuilder b)]) = _$StudentPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentPage> get serializer => _$StudentPageSerializer();
}

class _$StudentPageSerializer implements PrimitiveSerializer<StudentPage> {
  @override
  final Iterable<Type> types = const [StudentPage, _$StudentPage];

  @override
  final String wireName = r'StudentPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(Student)]),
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
    StudentPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Student)]),
          ) as BuiltList<Student>?;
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
  StudentPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentPageBuilder();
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


