//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:school_api_client/src/model/attendance_bulk_upsert_records_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attendance_bulk_upsert.g.dart';

/// AttendanceBulkUpsert
///
/// Properties:
/// * [records] 
@BuiltValue()
abstract class AttendanceBulkUpsert implements Built<AttendanceBulkUpsert, AttendanceBulkUpsertBuilder> {
  @BuiltValueField(wireName: r'records')
  BuiltList<AttendanceBulkUpsertRecordsInner> get records;

  AttendanceBulkUpsert._();

  factory AttendanceBulkUpsert([void updates(AttendanceBulkUpsertBuilder b)]) = _$AttendanceBulkUpsert;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttendanceBulkUpsertBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttendanceBulkUpsert> get serializer => _$AttendanceBulkUpsertSerializer();
}

class _$AttendanceBulkUpsertSerializer implements PrimitiveSerializer<AttendanceBulkUpsert> {
  @override
  final Iterable<Type> types = const [AttendanceBulkUpsert, _$AttendanceBulkUpsert];

  @override
  final String wireName = r'AttendanceBulkUpsert';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttendanceBulkUpsert object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'records';
    yield serializers.serialize(
      object.records,
      specifiedType: const FullType(BuiltList, [FullType(AttendanceBulkUpsertRecordsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AttendanceBulkUpsert object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttendanceBulkUpsertBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'records':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AttendanceBulkUpsertRecordsInner)]),
          ) as BuiltList<AttendanceBulkUpsertRecordsInner>;
          result.records.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttendanceBulkUpsert deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttendanceBulkUpsertBuilder();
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


