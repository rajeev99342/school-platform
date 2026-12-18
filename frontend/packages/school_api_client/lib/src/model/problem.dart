//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/problem_field_errors_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'problem.g.dart';

/// Problem
///
/// Properties:
/// * [type] 
/// * [title] 
/// * [status] 
/// * [detail] 
/// * [instance] 
/// * [code] - Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE, METHOD_NOT_ALLOWED, VALIDATION_FAILED, INVALID_REQUEST, DUPLICATE_CODE, VERSION_CONFLICT, NOT_FOUND, CAMPUS_STATE_CONFLICT, SCHOOL_STATE_CONFLICT (ADR-028), SCHOOL_CODE_STATE_CONFLICT (ADR-029), DUPLICATE_NAME, DUPLICATE_DISPLAY_ORDER, ACADEMIC_YEAR_OVERLAP, ACADEMIC_YEAR_STATE_CONFLICT, SECTION_STATE_CONFLICT (ADR-030) and UNSUPPORTED_MEDIA_TYPE (ADR-027).
/// * [traceId] 
/// * [fieldErrors] - Present with VALIDATION_FAILED (one entry per invalid field), DUPLICATE_CODE (an entry for `code`), DUPLICATE_NAME (`name`), DUPLICATE_DISPLAY_ORDER (`displayOrder`), ACADEMIC_YEAR_OVERLAP (`startsOn` and `endsOn`) and SECTION_STATE_CONFLICT when a referenced year, grade or campus is not usable (`academicYearId`, `gradeLevelId` or `campusId`); absent otherwise. `field` is the JSON property path in the request body, dot-separated for nested objects (for example `address.pinCode`). `message` is human-readable English and not stable; clients key on `field`.
@BuiltValue()
abstract class Problem implements Built<Problem, ProblemBuilder> {
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  int get status;

  @BuiltValueField(wireName: r'detail')
  String? get detail;

  @BuiltValueField(wireName: r'instance')
  String? get instance;

  /// Stable machine-readable error code. Open set: clients must tolerate codes they do not know. Known codes include UNAUTHENTICATED, SCHOOL_CONTEXT_REQUIRED, SCHOOL_ACCESS_DENIED, PERMISSION_DENIED, ACCOUNT_INACTIVE, METHOD_NOT_ALLOWED, VALIDATION_FAILED, INVALID_REQUEST, DUPLICATE_CODE, VERSION_CONFLICT, NOT_FOUND, CAMPUS_STATE_CONFLICT, SCHOOL_STATE_CONFLICT (ADR-028), SCHOOL_CODE_STATE_CONFLICT (ADR-029), DUPLICATE_NAME, DUPLICATE_DISPLAY_ORDER, ACADEMIC_YEAR_OVERLAP, ACADEMIC_YEAR_STATE_CONFLICT, SECTION_STATE_CONFLICT (ADR-030) and UNSUPPORTED_MEDIA_TYPE (ADR-027).
  @BuiltValueField(wireName: r'code')
  String? get code;

  @BuiltValueField(wireName: r'traceId')
  String? get traceId;

  /// Present with VALIDATION_FAILED (one entry per invalid field), DUPLICATE_CODE (an entry for `code`), DUPLICATE_NAME (`name`), DUPLICATE_DISPLAY_ORDER (`displayOrder`), ACADEMIC_YEAR_OVERLAP (`startsOn` and `endsOn`) and SECTION_STATE_CONFLICT when a referenced year, grade or campus is not usable (`academicYearId`, `gradeLevelId` or `campusId`); absent otherwise. `field` is the JSON property path in the request body, dot-separated for nested objects (for example `address.pinCode`). `message` is human-readable English and not stable; clients key on `field`.
  @BuiltValueField(wireName: r'fieldErrors')
  BuiltList<ProblemFieldErrorsInner>? get fieldErrors;

  Problem._();

  factory Problem([void updates(ProblemBuilder b)]) = _$Problem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProblemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Problem> get serializer => _$ProblemSerializer();
}

class _$ProblemSerializer implements PrimitiveSerializer<Problem> {
  @override
  final Iterable<Type> types = const [Problem, _$Problem];

  @override
  final String wireName = r'Problem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Problem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(int),
    );
    if (object.detail != null) {
      yield r'detail';
      yield serializers.serialize(
        object.detail,
        specifiedType: const FullType(String),
      );
    }
    if (object.instance != null) {
      yield r'instance';
      yield serializers.serialize(
        object.instance,
        specifiedType: const FullType(String),
      );
    }
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType(String),
      );
    }
    if (object.traceId != null) {
      yield r'traceId';
      yield serializers.serialize(
        object.traceId,
        specifiedType: const FullType(String),
      );
    }
    if (object.fieldErrors != null) {
      yield r'fieldErrors';
      yield serializers.serialize(
        object.fieldErrors,
        specifiedType: const FullType(BuiltList, [FullType(ProblemFieldErrorsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Problem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProblemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.status = valueDes;
          break;
        case r'detail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.detail = valueDes;
          break;
        case r'instance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.instance = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.code = valueDes;
          break;
        case r'traceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.traceId = valueDes;
          break;
        case r'fieldErrors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProblemFieldErrorsInner)]),
          ) as BuiltList<ProblemFieldErrorsInner>?;
          if (valueDes == null) continue;
          result.fieldErrors.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Problem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProblemBuilder();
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


