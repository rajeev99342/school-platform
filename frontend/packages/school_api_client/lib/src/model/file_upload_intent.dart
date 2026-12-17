//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'file_upload_intent.g.dart';

/// FileUploadIntent
///
/// Properties:
/// * [fileId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [uploadUrl] 
/// * [httpMethod] 
/// * [requiredHeaders] 
/// * [expiresAt] 
@BuiltValue()
abstract class FileUploadIntent implements Built<FileUploadIntent, FileUploadIntentBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'fileId')
  int? get fileId;

  @BuiltValueField(wireName: r'uploadUrl')
  String? get uploadUrl;

  @BuiltValueField(wireName: r'httpMethod')
  FileUploadIntentHttpMethodEnum? get httpMethod;
  // enum httpMethodEnum {  PUT,  };

  @BuiltValueField(wireName: r'requiredHeaders')
  BuiltMap<String, String>? get requiredHeaders;

  @BuiltValueField(wireName: r'expiresAt')
  DateTime? get expiresAt;

  FileUploadIntent._();

  factory FileUploadIntent([void updates(FileUploadIntentBuilder b)]) = _$FileUploadIntent;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FileUploadIntentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FileUploadIntent> get serializer => _$FileUploadIntentSerializer();
}

class _$FileUploadIntentSerializer implements PrimitiveSerializer<FileUploadIntent> {
  @override
  final Iterable<Type> types = const [FileUploadIntent, _$FileUploadIntent];

  @override
  final String wireName = r'FileUploadIntent';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FileUploadIntent object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.fileId != null) {
      yield r'fileId';
      yield serializers.serialize(
        object.fileId,
        specifiedType: const FullType(int),
      );
    }
    if (object.uploadUrl != null) {
      yield r'uploadUrl';
      yield serializers.serialize(
        object.uploadUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.httpMethod != null) {
      yield r'httpMethod';
      yield serializers.serialize(
        object.httpMethod,
        specifiedType: const FullType(FileUploadIntentHttpMethodEnum),
      );
    }
    if (object.requiredHeaders != null) {
      yield r'requiredHeaders';
      yield serializers.serialize(
        object.requiredHeaders,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    if (object.expiresAt != null) {
      yield r'expiresAt';
      yield serializers.serialize(
        object.expiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FileUploadIntent object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FileUploadIntentBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fileId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.fileId = valueDes;
          break;
        case r'uploadUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uploadUrl = valueDes;
          break;
        case r'httpMethod':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(FileUploadIntentHttpMethodEnum),
          ) as FileUploadIntentHttpMethodEnum?;
          if (valueDes == null) continue;
          result.httpMethod = valueDes;
          break;
        case r'requiredHeaders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.requiredHeaders.replace(valueDes);
          break;
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FileUploadIntent deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FileUploadIntentBuilder();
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


class FileUploadIntentHttpMethodEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PUT')
  static const FileUploadIntentHttpMethodEnum PUT = _$fileUploadIntentHttpMethodEnum_PUT;

  static Serializer<FileUploadIntentHttpMethodEnum> get serializer => _$fileUploadIntentHttpMethodEnumSerializer;

  const FileUploadIntentHttpMethodEnum._(String name): super(name);

  static BuiltSet<FileUploadIntentHttpMethodEnum> get values => _$fileUploadIntentHttpMethodEnumValues;
  static FileUploadIntentHttpMethodEnum valueOf(String name) => _$fileUploadIntentHttpMethodEnumValueOf(name);
}

