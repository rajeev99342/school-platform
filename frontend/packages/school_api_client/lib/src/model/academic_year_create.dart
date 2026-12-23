//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'academic_year_create.g.dart';

/// Unknown fields are ignored; schoolId is never accepted as tenant authority. Names are not trimmed: leading or trailing whitespace returns 400 VALIDATION_FAILED.
///
/// Properties:
/// * [name] - Unique in the school, case-insensitively (for example \"2026-27\").
/// * [startsOn] 
/// * [endsOn] - Must be after startsOn.
@BuiltValue()
abstract class AcademicYearCreate implements Built<AcademicYearCreate, AcademicYearCreateBuilder> {
  /// Unique in the school, case-insensitively (for example \"2026-27\").
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'startsOn')
  Date get startsOn;

  /// Must be after startsOn.
  @BuiltValueField(wireName: r'endsOn')
  Date get endsOn;

  AcademicYearCreate._();

  factory AcademicYearCreate([void updates(AcademicYearCreateBuilder b)]) = _$AcademicYearCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AcademicYearCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AcademicYearCreate> get serializer => _$AcademicYearCreateSerializer();
}

class _$AcademicYearCreateSerializer implements PrimitiveSerializer<AcademicYearCreate> {
  @override
  final Iterable<Type> types = const [AcademicYearCreate, _$AcademicYearCreate];

  @override
  final String wireName = r'AcademicYearCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AcademicYearCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'startsOn';
    yield serializers.serialize(
      object.startsOn,
      specifiedType: const FullType(Date),
    );
    yield r'endsOn';
    yield serializers.serialize(
      object.endsOn,
      specifiedType: const FullType(Date),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AcademicYearCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AcademicYearCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'startsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.startsOn = valueDes;
          break;
        case r'endsOn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.endsOn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AcademicYearCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AcademicYearCreateBuilder();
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


