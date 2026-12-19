//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/postal_address.dart';
import 'package:school_api_client/src/model/school_management_type.dart';
import 'package:school_api_client/src/model/school_board.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'platform_school_create.g.dart';

/// New school (ADR-028). The server sets status ACTIVE, defaultLanguage `en` and a temporary code; the permanent code is M2-01b. Field rules are those of SchoolProfilePatch: values are stored as sent and never trimmed, a whitespace-only value returns 400 VALIDATION_FAILED, and an explicit null for any field returns 400 VALIDATION_FAILED. Omit an optional field (or send an empty string for an optional text field) to leave it unset. Read-only fields (id, code, status, defaultLanguage, schoolId) return 400 VALIDATION_FAILED with a fieldErrors entry for each such field. Any other unknown field is ignored. The Principal invitation is not part of this version (M2-03).
///
/// Properties:
/// * [name] 
/// * [shortName] 
/// * [board] - CBSE when omitted.
/// * [managementType] 
/// * [affiliationNumber] 
/// * [udiseCode] - Exactly 11 digits (`^[0-9]{11}$`). Not unique across schools for now (Q-M2-2).
/// * [establishedYear] - 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
/// * [mediumOfInstruction] 
/// * [contactPhone] - E.164, for example +919876543210.
/// * [contactEmail] - An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked).
/// * [website] - An http or https URL.
/// * [timezone] - Exact IANA region id; Asia/Kolkata when omitted. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
/// * [address] - Address of the default campus. line1, city, state and pinCode are required here (400 VALIDATION_FAILED with fieldErrors such as `address.line1` when missing); line2, district and mapUrl are optional. As in CampusCreate, omit a field to leave it unset; an empty string returns 400 VALIDATION_FAILED.
@BuiltValue()
abstract class PlatformSchoolCreate implements Built<PlatformSchoolCreate, PlatformSchoolCreateBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'shortName')
  String get shortName;

  /// CBSE when omitted.
  @BuiltValueField(wireName: r'board')
  SchoolBoard? get board;
  // enum boardEnum {  CBSE,  ICSE,  STATE_BOARD,  IB,  CAMBRIDGE,  OTHER,  };

  @BuiltValueField(wireName: r'managementType')
  SchoolManagementType? get managementType;
  // enum managementTypeEnum {  PRIVATE_UNAIDED,  PRIVATE_AIDED,  GOVERNMENT,  LOCAL_BODY,  CENTRAL_GOVERNMENT,  OTHER,  };

  @BuiltValueField(wireName: r'affiliationNumber')
  String? get affiliationNumber;

  /// Exactly 11 digits (`^[0-9]{11}$`). Not unique across schools for now (Q-M2-2).
  @BuiltValueField(wireName: r'udiseCode')
  String? get udiseCode;

  /// 1800 or later and at most the current year (server-checked); the schema maximum 2100 is the database bound.
  @BuiltValueField(wireName: r'establishedYear')
  int? get establishedYear;

  @BuiltValueField(wireName: r'mediumOfInstruction')
  String? get mediumOfInstruction;

  /// E.164, for example +919876543210.
  @BuiltValueField(wireName: r'contactPhone')
  String get contactPhone;

  /// An email address whose domain contains a dot (`^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$`, server-checked).
  @BuiltValueField(wireName: r'contactEmail')
  String? get contactEmail;

  /// An http or https URL.
  @BuiltValueField(wireName: r'website')
  String? get website;

  /// Exact IANA region id; Asia/Kolkata when omitted. Offsets and offset-style ids (+05:30, UTC+5, GMT+5) and ids that differ only in case are refused.
  @BuiltValueField(wireName: r'timezone')
  String? get timezone;

  /// Address of the default campus. line1, city, state and pinCode are required here (400 VALIDATION_FAILED with fieldErrors such as `address.line1` when missing); line2, district and mapUrl are optional. As in CampusCreate, omit a field to leave it unset; an empty string returns 400 VALIDATION_FAILED.
  @BuiltValueField(wireName: r'address')
  PostalAddress get address;

  PlatformSchoolCreate._();

  factory PlatformSchoolCreate([void updates(PlatformSchoolCreateBuilder b)]) = _$PlatformSchoolCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PlatformSchoolCreateBuilder b) => b
      ..board = SchoolBoard.CBSE
      ..timezone = 'Asia/Kolkata';

  @BuiltValueSerializer(custom: true)
  static Serializer<PlatformSchoolCreate> get serializer => _$PlatformSchoolCreateSerializer();
}

class _$PlatformSchoolCreateSerializer implements PrimitiveSerializer<PlatformSchoolCreate> {
  @override
  final Iterable<Type> types = const [PlatformSchoolCreate, _$PlatformSchoolCreate];

  @override
  final String wireName = r'PlatformSchoolCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PlatformSchoolCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'shortName';
    yield serializers.serialize(
      object.shortName,
      specifiedType: const FullType(String),
    );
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
    yield r'contactPhone';
    yield serializers.serialize(
      object.contactPhone,
      specifiedType: const FullType(String),
    );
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
    yield r'address';
    yield serializers.serialize(
      object.address,
      specifiedType: const FullType(PostalAddress),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PlatformSchoolCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PlatformSchoolCreateBuilder result,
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
        case r'shortName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(String),
          ) as String;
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
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PostalAddress),
          ) as PostalAddress;
          result.address.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PlatformSchoolCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PlatformSchoolCreateBuilder();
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


