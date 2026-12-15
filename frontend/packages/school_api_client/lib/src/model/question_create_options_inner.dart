//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_create_options_inner.g.dart';

/// QuestionCreateOptionsInner
///
/// Properties:
/// * [key] 
/// * [text] 
/// * [isCorrect] 
@BuiltValue()
abstract class QuestionCreateOptionsInner implements Built<QuestionCreateOptionsInner, QuestionCreateOptionsInnerBuilder> {
  @BuiltValueField(wireName: r'key')
  String? get key;

  @BuiltValueField(wireName: r'text')
  String? get text;

  @BuiltValueField(wireName: r'isCorrect')
  bool? get isCorrect;

  QuestionCreateOptionsInner._();

  factory QuestionCreateOptionsInner([void updates(QuestionCreateOptionsInnerBuilder b)]) = _$QuestionCreateOptionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionCreateOptionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionCreateOptionsInner> get serializer => _$QuestionCreateOptionsInnerSerializer();
}

class _$QuestionCreateOptionsInnerSerializer implements PrimitiveSerializer<QuestionCreateOptionsInner> {
  @override
  final Iterable<Type> types = const [QuestionCreateOptionsInner, _$QuestionCreateOptionsInner];

  @override
  final String wireName = r'QuestionCreateOptionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionCreateOptionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.isCorrect != null) {
      yield r'isCorrect';
      yield serializers.serialize(
        object.isCorrect,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionCreateOptionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuestionCreateOptionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'isCorrect':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCorrect = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionCreateOptionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionCreateOptionsInnerBuilder();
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


