//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attendance_bulk_upsert_records_inner.g.dart';

/// AttendanceBulkUpsertRecordsInner
///
/// Properties:
/// * [studentId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [status] 
/// * [note] 
@BuiltValue()
abstract class AttendanceBulkUpsertRecordsInner implements Built<AttendanceBulkUpsertRecordsInner, AttendanceBulkUpsertRecordsInnerBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'studentId')
  int get studentId;

  @BuiltValueField(wireName: r'status')
  AttendanceBulkUpsertRecordsInnerStatusEnum get status;
  // enum statusEnum {  PRESENT,  ABSENT,  LATE,  EXCUSED,  };

  @BuiltValueField(wireName: r'note')
  String? get note;

  AttendanceBulkUpsertRecordsInner._();

  factory AttendanceBulkUpsertRecordsInner([void updates(AttendanceBulkUpsertRecordsInnerBuilder b)]) = _$AttendanceBulkUpsertRecordsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttendanceBulkUpsertRecordsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttendanceBulkUpsertRecordsInner> get serializer => _$AttendanceBulkUpsertRecordsInnerSerializer();
}

class _$AttendanceBulkUpsertRecordsInnerSerializer implements PrimitiveSerializer<AttendanceBulkUpsertRecordsInner> {
  @override
  final Iterable<Type> types = const [AttendanceBulkUpsertRecordsInner, _$AttendanceBulkUpsertRecordsInner];

  @override
  final String wireName = r'AttendanceBulkUpsertRecordsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttendanceBulkUpsertRecordsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'studentId';
    yield serializers.serialize(
      object.studentId,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AttendanceBulkUpsertRecordsInnerStatusEnum),
    );
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AttendanceBulkUpsertRecordsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttendanceBulkUpsertRecordsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'studentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.studentId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AttendanceBulkUpsertRecordsInnerStatusEnum),
          ) as AttendanceBulkUpsertRecordsInnerStatusEnum;
          result.status = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttendanceBulkUpsertRecordsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttendanceBulkUpsertRecordsInnerBuilder();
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


class AttendanceBulkUpsertRecordsInnerStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PRESENT')
  static const AttendanceBulkUpsertRecordsInnerStatusEnum PRESENT = _$attendanceBulkUpsertRecordsInnerStatusEnum_PRESENT;
  @BuiltValueEnumConst(wireName: r'ABSENT')
  static const AttendanceBulkUpsertRecordsInnerStatusEnum ABSENT = _$attendanceBulkUpsertRecordsInnerStatusEnum_ABSENT;
  @BuiltValueEnumConst(wireName: r'LATE')
  static const AttendanceBulkUpsertRecordsInnerStatusEnum LATE = _$attendanceBulkUpsertRecordsInnerStatusEnum_LATE;
  @BuiltValueEnumConst(wireName: r'EXCUSED')
  static const AttendanceBulkUpsertRecordsInnerStatusEnum EXCUSED = _$attendanceBulkUpsertRecordsInnerStatusEnum_EXCUSED;

  static Serializer<AttendanceBulkUpsertRecordsInnerStatusEnum> get serializer => _$attendanceBulkUpsertRecordsInnerStatusEnumSerializer;

  const AttendanceBulkUpsertRecordsInnerStatusEnum._(String name): super(name);

  static BuiltSet<AttendanceBulkUpsertRecordsInnerStatusEnum> get values => _$attendanceBulkUpsertRecordsInnerStatusEnumValues;
  static AttendanceBulkUpsertRecordsInnerStatusEnum valueOf(String name) => _$attendanceBulkUpsertRecordsInnerStatusEnumValueOf(name);
}

