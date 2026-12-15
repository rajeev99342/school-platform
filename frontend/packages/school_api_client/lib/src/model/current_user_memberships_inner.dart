//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'current_user_memberships_inner.g.dart';

/// CurrentUserMembershipsInner
///
/// Properties:
/// * [schoolId] 
/// * [schoolName] 
/// * [roles] 
/// * [status] 
@BuiltValue()
abstract class CurrentUserMembershipsInner implements Built<CurrentUserMembershipsInner, CurrentUserMembershipsInnerBuilder> {
  @BuiltValueField(wireName: r'schoolId')
  String get schoolId;

  @BuiltValueField(wireName: r'schoolName')
  String get schoolName;

  @BuiltValueField(wireName: r'roles')
  BuiltList<String> get roles;

  @BuiltValueField(wireName: r'status')
  String get status;

  CurrentUserMembershipsInner._();

  factory CurrentUserMembershipsInner([void updates(CurrentUserMembershipsInnerBuilder b)]) = _$CurrentUserMembershipsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrentUserMembershipsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrentUserMembershipsInner> get serializer => _$CurrentUserMembershipsInnerSerializer();
}

class _$CurrentUserMembershipsInnerSerializer implements PrimitiveSerializer<CurrentUserMembershipsInner> {
  @override
  final Iterable<Type> types = const [CurrentUserMembershipsInner, _$CurrentUserMembershipsInner];

  @override
  final String wireName = r'CurrentUserMembershipsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrentUserMembershipsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'schoolId';
    yield serializers.serialize(
      object.schoolId,
      specifiedType: const FullType(String),
    );
    yield r'schoolName';
    yield serializers.serialize(
      object.schoolName,
      specifiedType: const FullType(String),
    );
    yield r'roles';
    yield serializers.serialize(
      object.roles,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrentUserMembershipsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrentUserMembershipsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'schoolId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.schoolId = valueDes;
          break;
        case r'schoolName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.schoolName = valueDes;
          break;
        case r'roles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.roles.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  CurrentUserMembershipsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrentUserMembershipsInnerBuilder();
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


