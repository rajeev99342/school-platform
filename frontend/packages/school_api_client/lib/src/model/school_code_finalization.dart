//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_code_finalization.g.dart';

/// The permanent school code to set (ADR-029). Unknown fields are ignored; schoolId is never accepted as tenant authority. An explicit null for any field returns 400 VALIDATION_FAILED.
///
/// Properties:
/// * [code] - 4 to 20 upper-case letters, digits and hyphens, starting and ending with a letter or digit (server-checked, never trimmed or upper-cased). Also server-checked: no `--`, at least one letter, no `TMP-` prefix, and not a reserved word (ADMIN, PLATFORM, SYSTEM, SUPPORT, ROOT, API, TEST, DEMO, NULL, NONE). Unique across the platform, case-insensitively (409 DUPLICATE_CODE). Permanent once set.
/// * [version] - The school version last read (SchoolProfile.version). A stale value returns 409 VERSION_CONFLICT.
@BuiltValue()
abstract class SchoolCodeFinalization implements Built<SchoolCodeFinalization, SchoolCodeFinalizationBuilder> {
  /// 4 to 20 upper-case letters, digits and hyphens, starting and ending with a letter or digit (server-checked, never trimmed or upper-cased). Also server-checked: no `--`, at least one letter, no `TMP-` prefix, and not a reserved word (ADMIN, PLATFORM, SYSTEM, SUPPORT, ROOT, API, TEST, DEMO, NULL, NONE). Unique across the platform, case-insensitively (409 DUPLICATE_CODE). Permanent once set.
  @BuiltValueField(wireName: r'code')
  String get code;

  /// The school version last read (SchoolProfile.version). A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  SchoolCodeFinalization._();

  factory SchoolCodeFinalization([void updates(SchoolCodeFinalizationBuilder b)]) = _$SchoolCodeFinalization;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SchoolCodeFinalizationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SchoolCodeFinalization> get serializer => _$SchoolCodeFinalizationSerializer();
}

class _$SchoolCodeFinalizationSerializer implements PrimitiveSerializer<SchoolCodeFinalization> {
  @override
  final Iterable<Type> types = const [SchoolCodeFinalization, _$SchoolCodeFinalization];

  @override
  final String wireName = r'SchoolCodeFinalization';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SchoolCodeFinalization object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SchoolCodeFinalization object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SchoolCodeFinalizationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SchoolCodeFinalization deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SchoolCodeFinalizationBuilder();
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


