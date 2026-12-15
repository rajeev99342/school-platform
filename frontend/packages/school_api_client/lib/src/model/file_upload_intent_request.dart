//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'file_upload_intent_request.g.dart';

/// FileUploadIntentRequest
///
/// Properties:
/// * [filename] 
/// * [mimeType] 
/// * [sizeBytes] 
/// * [sha256] 
/// * [purpose] 
@BuiltValue()
abstract class FileUploadIntentRequest implements Built<FileUploadIntentRequest, FileUploadIntentRequestBuilder> {
  @BuiltValueField(wireName: r'filename')
  String get filename;

  @BuiltValueField(wireName: r'mimeType')
  String get mimeType;

  @BuiltValueField(wireName: r'sizeBytes')
  int get sizeBytes;

  @BuiltValueField(wireName: r'sha256')
  String? get sha256;

  @BuiltValueField(wireName: r'purpose')
  FileUploadIntentRequestPurposeEnum get purpose;
  // enum purposeEnum {  LEARNING_RESOURCE,  ASSIGNMENT_SUBMISSION,  PROFILE_DOCUMENT,  };

  FileUploadIntentRequest._();

  factory FileUploadIntentRequest([void updates(FileUploadIntentRequestBuilder b)]) = _$FileUploadIntentRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FileUploadIntentRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FileUploadIntentRequest> get serializer => _$FileUploadIntentRequestSerializer();
}

class _$FileUploadIntentRequestSerializer implements PrimitiveSerializer<FileUploadIntentRequest> {
  @override
  final Iterable<Type> types = const [FileUploadIntentRequest, _$FileUploadIntentRequest];

  @override
  final String wireName = r'FileUploadIntentRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FileUploadIntentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'filename';
    yield serializers.serialize(
      object.filename,
      specifiedType: const FullType(String),
    );
    yield r'mimeType';
    yield serializers.serialize(
      object.mimeType,
      specifiedType: const FullType(String),
    );
    yield r'sizeBytes';
    yield serializers.serialize(
      object.sizeBytes,
      specifiedType: const FullType(int),
    );
    if (object.sha256 != null) {
      yield r'sha256';
      yield serializers.serialize(
        object.sha256,
        specifiedType: const FullType(String),
      );
    }
    yield r'purpose';
    yield serializers.serialize(
      object.purpose,
      specifiedType: const FullType(FileUploadIntentRequestPurposeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FileUploadIntentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FileUploadIntentRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'filename':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.filename = valueDes;
          break;
        case r'mimeType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mimeType = valueDes;
          break;
        case r'sizeBytes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sizeBytes = valueDes;
          break;
        case r'sha256':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sha256 = valueDes;
          break;
        case r'purpose':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FileUploadIntentRequestPurposeEnum),
          ) as FileUploadIntentRequestPurposeEnum;
          result.purpose = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FileUploadIntentRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FileUploadIntentRequestBuilder();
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


class FileUploadIntentRequestPurposeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'LEARNING_RESOURCE')
  static const FileUploadIntentRequestPurposeEnum LEARNING_RESOURCE = _$fileUploadIntentRequestPurposeEnum_LEARNING_RESOURCE;
  @BuiltValueEnumConst(wireName: r'ASSIGNMENT_SUBMISSION')
  static const FileUploadIntentRequestPurposeEnum ASSIGNMENT_SUBMISSION = _$fileUploadIntentRequestPurposeEnum_ASSIGNMENT_SUBMISSION;
  @BuiltValueEnumConst(wireName: r'PROFILE_DOCUMENT')
  static const FileUploadIntentRequestPurposeEnum PROFILE_DOCUMENT = _$fileUploadIntentRequestPurposeEnum_PROFILE_DOCUMENT;

  static Serializer<FileUploadIntentRequestPurposeEnum> get serializer => _$fileUploadIntentRequestPurposeEnumSerializer;

  const FileUploadIntentRequestPurposeEnum._(String name): super(name);

  static BuiltSet<FileUploadIntentRequestPurposeEnum> get values => _$fileUploadIntentRequestPurposeEnumValues;
  static FileUploadIntentRequestPurposeEnum valueOf(String name) => _$fileUploadIntentRequestPurposeEnumValueOf(name);
}

