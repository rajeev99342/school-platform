//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/school_management_type.dart';
import 'package:school_api_client/src/model/school_status.dart';
import 'package:school_api_client/src/model/school_board.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_profile.g.dart';

/// Profile of the selected school (ADR-027). Optional fields that are unset are null or absent. The school has no address of its own: its address is the address of its default campus. Grade range and academic-year start month come from M2-02; logo, facilities and subscription fields are not part of this version.
///
/// Properties:
/// * [id] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [code] - School code. Read-only in every PATCH. A new school starts with a temporary `TMP-` code; the Principal sets the permanent code once through finalizeSchoolCode (ADR-029). Schools created before M2-01a may keep a legacy code.
/// * [codeFinalizedAt] - When the permanent code was set through finalizeSchoolCode; null or absent while the code is temporary or legacy (ADR-029). Once set, the code never changes.
/// * [name] 
/// * [shortName] 
/// * [board] 
/// * [managementType] 
/// * [affiliationNumber] 
/// * [udiseCode] - 11-digit UDISE+ code. Not unique across schools for now (Q-M2-2).
/// * [establishedYear] - 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
/// * [mediumOfInstruction] 
/// * [contactPhone] - E.164, for example +919876543210.
/// * [contactEmail] - An email address whose domain contains a dot (server-checked).
/// * [website] 
/// * [timezone] - Exact IANA region id, for example Asia/Kolkata.
/// * [defaultLanguage] - Always `en` in this version (owner decision; ADR-027).
/// * [status] 
/// * [version] - Optimistic-lock version. Send it back unchanged in the next PATCH.
@BuiltValue()
abstract class SchoolProfile implements Built<SchoolProfile, SchoolProfileBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'id')
  int get id;

  /// School code. Read-only in every PATCH. A new school starts with a temporary `TMP-` code; the Principal sets the permanent code once through finalizeSchoolCode (ADR-029). Schools created before M2-01a may keep a legacy code.
  @BuiltValueField(wireName: r'code')
  String get code;

  /// When the permanent code was set through finalizeSchoolCode; null or absent while the code is temporary or legacy (ADR-029). Once set, the code never changes.
  @BuiltValueField(wireName: r'codeFinalizedAt')
  DateTime? get codeFinalizedAt;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'shortName')
  String? get shortName;

  @BuiltValueField(wireName: r'board')
  SchoolBoard get board;
  // enum boardEnum {  CBSE,  ICSE,  STATE_BOARD,  IB,  CAMBRIDGE,  OTHER,  };

  @BuiltValueField(wireName: r'managementType')
  SchoolManagementType? get managementType;
  // enum managementTypeEnum {  PRIVATE_UNAIDED,  PRIVATE_AIDED,  GOVERNMENT,  LOCAL_BODY,  CENTRAL_GOVERNMENT,  OTHER,  };

  @BuiltValueField(wireName: r'affiliationNumber')
  String? get affiliationNumber;

  /// 11-digit UDISE+ code. Not unique across schools for now (Q-M2-2).
  @BuiltValueField(wireName: r'udiseCode')
  String? get udiseCode;

  /// 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
  @BuiltValueField(wireName: r'establishedYear')
  int? get establishedYear;

  @BuiltValueField(wireName: r'mediumOfInstruction')
  String? get mediumOfInstruction;

  /// E.164, for example +919876543210.
  @BuiltValueField(wireName: r'contactPhone')
  String? get contactPhone;

  /// An email address whose domain contains a dot (server-checked).
  @BuiltValueField(wireName: r'contactEmail')
  String? get contactEmail;

  @BuiltValueField(wireName: r'website')
  String? get website;

  /// Exact IANA region id, for example Asia/Kolkata.
  @BuiltValueField(wireName: r'timezone')
  String get timezone;

  /// Always `en` in this version (owner decision; ADR-027).
  @BuiltValueField(wireName: r'defaultLanguage')
  String get defaultLanguage;

  @BuiltValueField(wireName: r'status')
  SchoolStatus get status;
  // enum statusEnum {  ACTIVE,  SUSPENDED,  CLOSED,  };

  /// Optimistic-lock version. Send it back unchanged in the next PATCH.
  @BuiltValueField(wireName: r'version')
  int get version;

  SchoolProfile._();

  factory SchoolProfile([void updates(SchoolProfileBuilder b)]) = _$SchoolProfile;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SchoolProfileBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SchoolProfile> get serializer => _$SchoolProfileSerializer();
}

class _$SchoolProfileSerializer implements PrimitiveSerializer<SchoolProfile> {
  @override
  final Iterable<Type> types = const [SchoolProfile, _$SchoolProfile];

  @override
  final String wireName = r'SchoolProfile';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SchoolProfile object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.codeFinalizedAt != null) {
      yield r'codeFinalizedAt';
      yield serializers.serialize(
        object.codeFinalizedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.shortName != null) {
      yield r'shortName';
      yield serializers.serialize(
        object.shortName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'board';
    yield serializers.serialize(
      object.board,
      specifiedType: const FullType(SchoolBoard),
    );
    if (object.managementType != null) {
      yield r'managementType';
      yield serializers.serialize(
        object.managementType,
        specifiedType: const FullType.nullable(SchoolManagementType),
      );
    }
    if (object.affiliationNumber != null) {
      yield r'affiliationNumber';
      yield serializers.serialize(
        object.affiliationNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.udiseCode != null) {
      yield r'udiseCode';
      yield serializers.serialize(
        object.udiseCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.establishedYear != null) {
      yield r'establishedYear';
      yield serializers.serialize(
        object.establishedYear,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.mediumOfInstruction != null) {
      yield r'mediumOfInstruction';
      yield serializers.serialize(
        object.mediumOfInstruction,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.contactPhone != null) {
      yield r'contactPhone';
      yield serializers.serialize(
        object.contactPhone,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.contactEmail != null) {
      yield r'contactEmail';
      yield serializers.serialize(
        object.contactEmail,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.website != null) {
      yield r'website';
      yield serializers.serialize(
        object.website,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(String),
    );
    yield r'defaultLanguage';
    yield serializers.serialize(
      object.defaultLanguage,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SchoolStatus),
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
    SchoolProfile object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SchoolProfileBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'codeFinalizedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.codeFinalizedAt = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'shortName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortName = valueDes;
          break;
        case r'board':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SchoolBoard),
          ) as SchoolBoard;
          result.board = valueDes;
          break;
        case r'managementType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SchoolManagementType),
          ) as SchoolManagementType?;
          if (valueDes == null) continue;
          result.managementType = valueDes;
          break;
        case r'affiliationNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.affiliationNumber = valueDes;
          break;
        case r'udiseCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.udiseCode = valueDes;
          break;
        case r'establishedYear':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.establishedYear = valueDes;
          break;
        case r'mediumOfInstruction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mediumOfInstruction = valueDes;
          break;
        case r'contactPhone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contactPhone = valueDes;
          break;
        case r'contactEmail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contactEmail = valueDes;
          break;
        case r'website':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.website = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.timezone = valueDes;
          break;
        case r'defaultLanguage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.defaultLanguage = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SchoolStatus),
          ) as SchoolStatus;
          result.status = valueDes;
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
  SchoolProfile deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SchoolProfileBuilder();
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


