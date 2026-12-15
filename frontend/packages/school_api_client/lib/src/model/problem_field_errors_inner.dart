//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'problem_field_errors_inner.g.dart';

/// ProblemFieldErrorsInner
///
/// Properties:
/// * [field] 
/// * [message] 
@BuiltValue()
abstract class ProblemFieldErrorsInner implements Built<ProblemFieldErrorsInner, ProblemFieldErrorsInnerBuilder> {
  @BuiltValueField(wireName: r'field')
  String? get field;

  @BuiltValueField(wireName: r'message')
  String? get message;

  ProblemFieldErrorsInner._();

  factory ProblemFieldErrorsInner([void updates(ProblemFieldErrorsInnerBuilder b)]) = _$ProblemFieldErrorsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProblemFieldErrorsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProblemFieldErrorsInner> get serializer => _$ProblemFieldErrorsInnerSerializer();
}

class _$ProblemFieldErrorsInnerSerializer implements PrimitiveSerializer<ProblemFieldErrorsInner> {
  @override
  final Iterable<Type> types = const [ProblemFieldErrorsInner, _$ProblemFieldErrorsInner];

  @override
  final String wireName = r'ProblemFieldErrorsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProblemFieldErrorsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.field != null) {
      yield r'field';
      yield serializers.serialize(
        object.field,
        specifiedType: const FullType(String),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProblemFieldErrorsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProblemFieldErrorsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'field':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.field = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProblemFieldErrorsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProblemFieldErrorsInnerBuilder();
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


