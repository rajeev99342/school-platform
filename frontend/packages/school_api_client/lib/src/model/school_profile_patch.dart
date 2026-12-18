//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/school_management_type.dart';
import 'package:school_api_client/src/model/school_board.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'school_profile_patch.g.dart';

/// JSON merge patch (RFC 7396) of the editable school profile fields; send only the fields to change, plus `version`. Clearing: the generated Dart client cannot send an explicit JSON null (it omits null fields), so this API never uses null to clear. Send an empty string \"\" to clear an optional text field (shortName, affiliationNumber, udiseCode, mediumOfInstruction, contactPhone, contactEmail, website). An explicit null for any field returns 400 VALIDATION_FAILED. name, board and timezone cannot be cleared. managementType and establishedYear cannot be cleared in this version once set. Values are stored as sent and never trimmed; a whitespace-only value returns 400 VALIDATION_FAILED (ADR-015, ADR-027). Read-only fields (id, code, status, defaultLanguage, schoolId) return 400 VALIDATION_FAILED with a fieldErrors entry for each such field, even if the value is unchanged. Any other unknown field is ignored.
///
/// Properties:
/// * [version] - The version last read. A stale value returns 409 VERSION_CONFLICT.
/// * [name] 
/// * [shortName] - Empty string clears it.
/// * [board] 
/// * [managementType] 
/// * [affiliationNumber] - Empty string clears it.
/// * [udiseCode] - Exactly 11 digits (`^[0-9]{11}$`); empty string clears it.
/// * [establishedYear] - 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
/// * [mediumOfInstruction] - Empty string clears it.
/// * [contactPhone] - E.164 (`^[+][1-9][0-9]{7,14}$`); empty string clears it.
/// * [contactEmail] - An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked); empty string clears it.
/// * [website] - An http or https URL; empty string clears it.
/// * [timezone] - Exact IANA region id, for example Asia/Kolkata. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
@BuiltValue()
abstract class SchoolProfilePatch implements Built<SchoolProfilePatch, SchoolProfilePatchBuilder> {
  /// The version last read. A stale value returns 409 VERSION_CONFLICT.
  @BuiltValueField(wireName: r'version')
  int get version;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// Empty string clears it.
  @BuiltValueField(wireName: r'shortName')
  String? get shortName;

  @BuiltValueField(wireName: r'board')
  SchoolBoard? get board;
  // enum boardEnum {  CBSE,  ICSE,  STATE_BOARD,  IB,  CAMBRIDGE,  OTHER,  };

  @BuiltValueField(wireName: r'managementType')
  SchoolManagementType? get managementType;
  // enum managementTypeEnum {  PRIVATE_UNAIDED,  PRIVATE_AIDED,  GOVERNMENT,  LOCAL_BODY,  CENTRAL_GOVERNMENT,  OTHER,  };

  /// Empty string clears it.
  @BuiltValueField(wireName: r'affiliationNumber')
  String? get affiliationNumber;

  /// Exactly 11 digits (`^[0-9]{11}$`); empty string clears it.
  @BuiltValueField(wireName: r'udiseCode')
  String? get udiseCode;

  /// 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
  @BuiltValueField(wireName: r'establishedYear')
  int? get establishedYear;

  /// Empty string clears it.
  @BuiltValueField(wireName: r'mediumOfInstruction')
  String? get mediumOfInstruction;

  /// E.164 (`^[+][1-9][0-9]{7,14}$`); empty string clears it.
  @BuiltValueField(wireName: r'contactPhone')
  String? get contactPhone;

  /// An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked); empty string clears it.
  @BuiltValueField(wireName: r'contactEmail')
  String? get contactEmail;

  /// An http or https URL; empty string clears it.
  @BuiltValueField(wireName: r'website')
  String? get website;

  /// Exact IANA region id, for example Asia/Kolkata. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
  @BuiltValueField(wireName: r'timezone')
  String? get timezone;

  SchoolProfilePatch._();

  factory SchoolProfilePatch([void updates(SchoolProfilePatchBuilder b)]) = _$SchoolProfilePatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SchoolProfilePatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SchoolProfilePatch> get serializer => _$SchoolProfilePatchSerializer();
}

class _$SchoolProfilePatchSerializer implements PrimitiveSerializer<SchoolProfilePatch> {
  @override
  final Iterable<Type> types = const [SchoolProfilePatch, _$SchoolProfilePatch];

  @override
  final String wireName = r'SchoolProfilePatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SchoolProfilePatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.shortName != null) {
      yield r'shortName';
      yield serializers.serialize(
        object.shortName,
        specifiedType: const FullType(String),
      );
    }
    if (object.board != null) {
      yield r'board';
      yield serializers.serialize(
        object.board,
        specifiedType: const FullType(SchoolBoard),
      );
    }
    if (object.managementType != null) {
      yield r'managementType';
      yield serializers.serialize(
        object.managementType,
        specifiedType: const FullType(SchoolManagementType),
      );
    }
    if (object.affiliationNumber != null) {
      yield r'affiliationNumber';
      yield serializers.serialize(
        object.affiliationNumber,
        specifiedType: const FullType(String),
      );
    }
    if (object.udiseCode != null) {
      yield r'udiseCode';
      yield serializers.serialize(
        object.udiseCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.establishedYear != null) {
      yield r'establishedYear';
      yield serializers.serialize(
        object.establishedYear,
        specifiedType: const FullType(int),
      );
    }
    if (object.mediumOfInstruction != null) {
      yield r'mediumOfInstruction';
      yield serializers.serialize(
        object.mediumOfInstruction,
        specifiedType: const FullType(String),
      );
    }
    if (object.contactPhone != null) {
      yield r'contactPhone';
      yield serializers.serialize(
        object.contactPhone,
        specifiedType: const FullType(String),
      );
    }
    if (object.contactEmail != null) {
      yield r'contactEmail';
      yield serializers.serialize(
        object.contactEmail,
        specifiedType: const FullType(String),
      );
    }
    if (object.website != null) {
      yield r'website';
      yield serializers.serialize(
        object.website,
        specifiedType: const FullType(String),
      );
    }
    if (object.timezone != null) {
      yield r'timezone';
      yield serializers.serialize(
        object.timezone,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SchoolProfilePatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SchoolProfilePatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(SchoolBoard),
          ) as SchoolBoard?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.timezone = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SchoolProfilePatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SchoolProfilePatchBuilder();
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


