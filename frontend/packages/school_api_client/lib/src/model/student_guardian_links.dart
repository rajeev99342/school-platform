//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/student_guardian_links_guardians_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_guardian_links.g.dart';

/// StudentGuardianLinks
///
/// Properties:
/// * [guardians] 
@BuiltValue()
abstract class StudentGuardianLinks implements Built<StudentGuardianLinks, StudentGuardianLinksBuilder> {
  @BuiltValueField(wireName: r'guardians')
  BuiltList<StudentGuardianLinksGuardiansInner> get guardians;

  StudentGuardianLinks._();

  factory StudentGuardianLinks([void updates(StudentGuardianLinksBuilder b)]) = _$StudentGuardianLinks;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentGuardianLinksBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentGuardianLinks> get serializer => _$StudentGuardianLinksSerializer();
}

class _$StudentGuardianLinksSerializer implements PrimitiveSerializer<StudentGuardianLinks> {
  @override
  final Iterable<Type> types = const [StudentGuardianLinks, _$StudentGuardianLinks];

  @override
  final String wireName = r'StudentGuardianLinks';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentGuardianLinks object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'guardians';
    yield serializers.serialize(
      object.guardians,
      specifiedType: const FullType(BuiltList, [FullType(StudentGuardianLinksGuardiansInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentGuardianLinks object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentGuardianLinksBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'guardians':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(StudentGuardianLinksGuardiansInner)]),
          ) as BuiltList<StudentGuardianLinksGuardiansInner>;
          result.guardians.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentGuardianLinks deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentGuardianLinksBuilder();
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


