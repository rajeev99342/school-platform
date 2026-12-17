//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'student_guardian_links_guardians_inner.g.dart';

/// StudentGuardianLinksGuardiansInner
///
/// Properties:
/// * [guardianId] - Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
/// * [relationship] 
/// * [isPrimary] 
/// * [canReceiveAcademicUpdates] 
/// * [canReceiveFinancialUpdates] 
/// * [canPickUp] 
@BuiltValue()
abstract class StudentGuardianLinksGuardiansInner implements Built<StudentGuardianLinksGuardiansInner, StudentGuardianLinksGuardiansInnerBuilder> {
  /// Database id (BIGINT AUTO_INCREMENT, Java long; ADR-018). Always a positive integer no larger than 2^53 - 1, so it is exact in JavaScript and Flutter web. Ids are not secrets: every request is still checked for school membership, permission and object ownership.
  @BuiltValueField(wireName: r'guardianId')
  int get guardianId;

  @BuiltValueField(wireName: r'relationship')
  String get relationship;

  @BuiltValueField(wireName: r'isPrimary')
  bool? get isPrimary;

  @BuiltValueField(wireName: r'canReceiveAcademicUpdates')
  bool? get canReceiveAcademicUpdates;

  @BuiltValueField(wireName: r'canReceiveFinancialUpdates')
  bool? get canReceiveFinancialUpdates;

  @BuiltValueField(wireName: r'canPickUp')
  bool? get canPickUp;

  StudentGuardianLinksGuardiansInner._();

  factory StudentGuardianLinksGuardiansInner([void updates(StudentGuardianLinksGuardiansInnerBuilder b)]) = _$StudentGuardianLinksGuardiansInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StudentGuardianLinksGuardiansInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StudentGuardianLinksGuardiansInner> get serializer => _$StudentGuardianLinksGuardiansInnerSerializer();
}

class _$StudentGuardianLinksGuardiansInnerSerializer implements PrimitiveSerializer<StudentGuardianLinksGuardiansInner> {
  @override
  final Iterable<Type> types = const [StudentGuardianLinksGuardiansInner, _$StudentGuardianLinksGuardiansInner];

  @override
  final String wireName = r'StudentGuardianLinksGuardiansInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StudentGuardianLinksGuardiansInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'guardianId';
    yield serializers.serialize(
      object.guardianId,
      specifiedType: const FullType(int),
    );
    yield r'relationship';
    yield serializers.serialize(
      object.relationship,
      specifiedType: const FullType(String),
    );
    if (object.isPrimary != null) {
      yield r'isPrimary';
      yield serializers.serialize(
        object.isPrimary,
        specifiedType: const FullType(bool),
      );
    }
    if (object.canReceiveAcademicUpdates != null) {
      yield r'canReceiveAcademicUpdates';
      yield serializers.serialize(
        object.canReceiveAcademicUpdates,
        specifiedType: const FullType(bool),
      );
    }
    if (object.canReceiveFinancialUpdates != null) {
      yield r'canReceiveFinancialUpdates';
      yield serializers.serialize(
        object.canReceiveFinancialUpdates,
        specifiedType: const FullType(bool),
      );
    }
    if (object.canPickUp != null) {
      yield r'canPickUp';
      yield serializers.serialize(
        object.canPickUp,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StudentGuardianLinksGuardiansInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StudentGuardianLinksGuardiansInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'guardianId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.guardianId = valueDes;
          break;
        case r'relationship':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.relationship = valueDes;
          break;
        case r'isPrimary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isPrimary = valueDes;
          break;
        case r'canReceiveAcademicUpdates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canReceiveAcademicUpdates = valueDes;
          break;
        case r'canReceiveFinancialUpdates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canReceiveFinancialUpdates = valueDes;
          break;
        case r'canPickUp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canPickUp = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StudentGuardianLinksGuardiansInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StudentGuardianLinksGuardiansInnerBuilder();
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


