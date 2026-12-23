//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/school_profile.dart';
import 'package:school_api_client/src/model/campus.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'platform_school.g.dart';

/// A school as the Platform Admin sees it (ADR-028): its profile and its default campus. Contains no user, membership, student or guardian data.
///
/// Properties:
/// * [profile] 
/// * [defaultCampus] - The school's default campus; null or absent when the school has no campus (possible only for schools created before M2-01a). Its `version` is the one to send to updatePlatformSchoolDefaultCampus.
/// * [createdAt] - When the school was created.
@BuiltValue()
abstract class PlatformSchool implements Built<PlatformSchool, PlatformSchoolBuilder> {
  @BuiltValueField(wireName: r'profile')
  SchoolProfile get profile;

  /// The school's default campus; null or absent when the school has no campus (possible only for schools created before M2-01a). Its `version` is the one to send to updatePlatformSchoolDefaultCampus.
  @BuiltValueField(wireName: r'defaultCampus')
  Campus? get defaultCampus;

  /// When the school was created.
  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  PlatformSchool._();

  factory PlatformSchool([void updates(PlatformSchoolBuilder b)]) = _$PlatformSchool;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PlatformSchoolBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PlatformSchool> get serializer => _$PlatformSchoolSerializer();
}

class _$PlatformSchoolSerializer implements PrimitiveSerializer<PlatformSchool> {
  @override
  final Iterable<Type> types = const [PlatformSchool, _$PlatformSchool];

  @override
  final String wireName = r'PlatformSchool';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PlatformSchool object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'profile';
    yield serializers.serialize(
      object.profile,
      specifiedType: const FullType(SchoolProfile),
    );
    if (object.defaultCampus != null) {
      yield r'defaultCampus';
      yield serializers.serialize(
        object.defaultCampus,
        specifiedType: const FullType.nullable(Campus),
      );
    }
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PlatformSchool object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PlatformSchoolBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'profile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SchoolProfile),
          ) as SchoolProfile;
          result.profile.replace(valueDes);
          break;
        case r'defaultCampus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Campus),
          ) as Campus?;
          if (valueDes == null) continue;
          result.defaultCampus.replace(valueDes);
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PlatformSchool deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PlatformSchoolBuilder();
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


