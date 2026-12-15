// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AnnouncementCreateAudienceTypeEnum
    _$announcementCreateAudienceTypeEnum_SCHOOL =
    const AnnouncementCreateAudienceTypeEnum._('SCHOOL');
const AnnouncementCreateAudienceTypeEnum
    _$announcementCreateAudienceTypeEnum_SECTION =
    const AnnouncementCreateAudienceTypeEnum._('SECTION');
const AnnouncementCreateAudienceTypeEnum
    _$announcementCreateAudienceTypeEnum_TEACHERS =
    const AnnouncementCreateAudienceTypeEnum._('TEACHERS');
const AnnouncementCreateAudienceTypeEnum
    _$announcementCreateAudienceTypeEnum_PARENTS =
    const AnnouncementCreateAudienceTypeEnum._('PARENTS');
const AnnouncementCreateAudienceTypeEnum
    _$announcementCreateAudienceTypeEnum_STUDENTS =
    const AnnouncementCreateAudienceTypeEnum._('STUDENTS');

AnnouncementCreateAudienceTypeEnum _$announcementCreateAudienceTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'SCHOOL':
      return _$announcementCreateAudienceTypeEnum_SCHOOL;
    case 'SECTION':
      return _$announcementCreateAudienceTypeEnum_SECTION;
    case 'TEACHERS':
      return _$announcementCreateAudienceTypeEnum_TEACHERS;
    case 'PARENTS':
      return _$announcementCreateAudienceTypeEnum_PARENTS;
    case 'STUDENTS':
      return _$announcementCreateAudienceTypeEnum_STUDENTS;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AnnouncementCreateAudienceTypeEnum>
    _$announcementCreateAudienceTypeEnumValues = BuiltSet<
        AnnouncementCreateAudienceTypeEnum>(const <AnnouncementCreateAudienceTypeEnum>[
  _$announcementCreateAudienceTypeEnum_SCHOOL,
  _$announcementCreateAudienceTypeEnum_SECTION,
  _$announcementCreateAudienceTypeEnum_TEACHERS,
  _$announcementCreateAudienceTypeEnum_PARENTS,
  _$announcementCreateAudienceTypeEnum_STUDENTS,
]);

Serializer<AnnouncementCreateAudienceTypeEnum>
    _$announcementCreateAudienceTypeEnumSerializer =
    _$AnnouncementCreateAudienceTypeEnumSerializer();

class _$AnnouncementCreateAudienceTypeEnumSerializer
    implements PrimitiveSerializer<AnnouncementCreateAudienceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SCHOOL': 'SCHOOL',
    'SECTION': 'SECTION',
    'TEACHERS': 'TEACHERS',
    'PARENTS': 'PARENTS',
    'STUDENTS': 'STUDENTS',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SCHOOL': 'SCHOOL',
    'SECTION': 'SECTION',
    'TEACHERS': 'TEACHERS',
    'PARENTS': 'PARENTS',
    'STUDENTS': 'STUDENTS',
  };

  @override
  final Iterable<Type> types = const <Type>[AnnouncementCreateAudienceTypeEnum];
  @override
  final String wireName = 'AnnouncementCreateAudienceTypeEnum';

  @override
  Object serialize(
          Serializers serializers, AnnouncementCreateAudienceTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AnnouncementCreateAudienceTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AnnouncementCreateAudienceTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

abstract class AnnouncementCreateBuilder {
  void replace(AnnouncementCreate other);
  void update(void Function(AnnouncementCreateBuilder) updates);
  String? get title;
  set title(String? title);

  String? get body;
  set body(String? body);

  AnnouncementCreateAudienceTypeEnum? get audienceType;
  set audienceType(AnnouncementCreateAudienceTypeEnum? audienceType);

  ListBuilder<String> get targetSectionIds;
  set targetSectionIds(ListBuilder<String>? targetSectionIds);

  DateTime? get publishAt;
  set publishAt(DateTime? publishAt);

  DateTime? get expiresAt;
  set expiresAt(DateTime? expiresAt);
}

class _$$AnnouncementCreate extends $AnnouncementCreate {
  @override
  final String title;
  @override
  final String body;
  @override
  final AnnouncementCreateAudienceTypeEnum audienceType;
  @override
  final BuiltList<String>? targetSectionIds;
  @override
  final DateTime? publishAt;
  @override
  final DateTime? expiresAt;

  factory _$$AnnouncementCreate(
          [void Function($AnnouncementCreateBuilder)? updates]) =>
      ($AnnouncementCreateBuilder()..update(updates))._build();

  _$$AnnouncementCreate._(
      {required this.title,
      required this.body,
      required this.audienceType,
      this.targetSectionIds,
      this.publishAt,
      this.expiresAt})
      : super._();
  @override
  $AnnouncementCreate rebuild(
          void Function($AnnouncementCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $AnnouncementCreateBuilder toBuilder() =>
      $AnnouncementCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $AnnouncementCreate &&
        title == other.title &&
        body == other.body &&
        audienceType == other.audienceType &&
        targetSectionIds == other.targetSectionIds &&
        publishAt == other.publishAt &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jc(_$hash, audienceType.hashCode);
    _$hash = $jc(_$hash, targetSectionIds.hashCode);
    _$hash = $jc(_$hash, publishAt.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$AnnouncementCreate')
          ..add('title', title)
          ..add('body', body)
          ..add('audienceType', audienceType)
          ..add('targetSectionIds', targetSectionIds)
          ..add('publishAt', publishAt)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class $AnnouncementCreateBuilder
    implements
        Builder<$AnnouncementCreate, $AnnouncementCreateBuilder>,
        AnnouncementCreateBuilder {
  _$$AnnouncementCreate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(covariant String? title) => _$this._title = title;

  String? _body;
  String? get body => _$this._body;
  set body(covariant String? body) => _$this._body = body;

  AnnouncementCreateAudienceTypeEnum? _audienceType;
  AnnouncementCreateAudienceTypeEnum? get audienceType => _$this._audienceType;
  set audienceType(
          covariant AnnouncementCreateAudienceTypeEnum? audienceType) =>
      _$this._audienceType = audienceType;

  ListBuilder<String>? _targetSectionIds;
  ListBuilder<String> get targetSectionIds =>
      _$this._targetSectionIds ??= ListBuilder<String>();
  set targetSectionIds(covariant ListBuilder<String>? targetSectionIds) =>
      _$this._targetSectionIds = targetSectionIds;

  DateTime? _publishAt;
  DateTime? get publishAt => _$this._publishAt;
  set publishAt(covariant DateTime? publishAt) => _$this._publishAt = publishAt;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(covariant DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  $AnnouncementCreateBuilder() {
    $AnnouncementCreate._defaults(this);
  }

  $AnnouncementCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _body = $v.body;
      _audienceType = $v.audienceType;
      _targetSectionIds = $v.targetSectionIds?.toBuilder();
      _publishAt = $v.publishAt;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $AnnouncementCreate other) {
    _$v = other as _$$AnnouncementCreate;
  }

  @override
  void update(void Function($AnnouncementCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $AnnouncementCreate build() => _build();

  _$$AnnouncementCreate _build() {
    _$$AnnouncementCreate _$result;
    try {
      _$result = _$v ??
          _$$AnnouncementCreate._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'$AnnouncementCreate', 'title'),
            body: BuiltValueNullFieldError.checkNotNull(
                body, r'$AnnouncementCreate', 'body'),
            audienceType: BuiltValueNullFieldError.checkNotNull(
                audienceType, r'$AnnouncementCreate', 'audienceType'),
            targetSectionIds: _targetSectionIds?.build(),
            publishAt: publishAt,
            expiresAt: expiresAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targetSectionIds';
        _targetSectionIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$AnnouncementCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
