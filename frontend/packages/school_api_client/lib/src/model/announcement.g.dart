// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnum_SCHOOL =
    const AnnouncementAudienceTypeEnum._('SCHOOL');
const AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnum_SECTION =
    const AnnouncementAudienceTypeEnum._('SECTION');
const AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnum_TEACHERS =
    const AnnouncementAudienceTypeEnum._('TEACHERS');
const AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnum_PARENTS =
    const AnnouncementAudienceTypeEnum._('PARENTS');
const AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnum_STUDENTS =
    const AnnouncementAudienceTypeEnum._('STUDENTS');

AnnouncementAudienceTypeEnum _$announcementAudienceTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'SCHOOL':
      return _$announcementAudienceTypeEnum_SCHOOL;
    case 'SECTION':
      return _$announcementAudienceTypeEnum_SECTION;
    case 'TEACHERS':
      return _$announcementAudienceTypeEnum_TEACHERS;
    case 'PARENTS':
      return _$announcementAudienceTypeEnum_PARENTS;
    case 'STUDENTS':
      return _$announcementAudienceTypeEnum_STUDENTS;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AnnouncementAudienceTypeEnum>
    _$announcementAudienceTypeEnumValues =
    BuiltSet<AnnouncementAudienceTypeEnum>(const <AnnouncementAudienceTypeEnum>[
  _$announcementAudienceTypeEnum_SCHOOL,
  _$announcementAudienceTypeEnum_SECTION,
  _$announcementAudienceTypeEnum_TEACHERS,
  _$announcementAudienceTypeEnum_PARENTS,
  _$announcementAudienceTypeEnum_STUDENTS,
]);

Serializer<AnnouncementAudienceTypeEnum>
    _$announcementAudienceTypeEnumSerializer =
    _$AnnouncementAudienceTypeEnumSerializer();

class _$AnnouncementAudienceTypeEnumSerializer
    implements PrimitiveSerializer<AnnouncementAudienceTypeEnum> {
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
  final Iterable<Type> types = const <Type>[AnnouncementAudienceTypeEnum];
  @override
  final String wireName = 'AnnouncementAudienceTypeEnum';

  @override
  Object serialize(Serializers serializers, AnnouncementAudienceTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AnnouncementAudienceTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AnnouncementAudienceTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$Announcement extends Announcement {
  @override
  final String? id;
  @override
  final String? status;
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

  factory _$Announcement([void Function(AnnouncementBuilder)? updates]) =>
      (AnnouncementBuilder()..update(updates))._build();

  _$Announcement._(
      {this.id,
      this.status,
      required this.title,
      required this.body,
      required this.audienceType,
      this.targetSectionIds,
      this.publishAt,
      this.expiresAt})
      : super._();
  @override
  Announcement rebuild(void Function(AnnouncementBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AnnouncementBuilder toBuilder() => AnnouncementBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Announcement &&
        id == other.id &&
        status == other.status &&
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
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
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
    return (newBuiltValueToStringHelper(r'Announcement')
          ..add('id', id)
          ..add('status', status)
          ..add('title', title)
          ..add('body', body)
          ..add('audienceType', audienceType)
          ..add('targetSectionIds', targetSectionIds)
          ..add('publishAt', publishAt)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class AnnouncementBuilder
    implements
        Builder<Announcement, AnnouncementBuilder>,
        AnnouncementCreateBuilder {
  _$Announcement? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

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

  AnnouncementBuilder() {
    Announcement._defaults(this);
  }

  AnnouncementBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _status = $v.status;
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
  void replace(covariant Announcement other) {
    _$v = other as _$Announcement;
  }

  @override
  void update(void Function(AnnouncementBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Announcement build() => _build();

  _$Announcement _build() {
    _$Announcement _$result;
    try {
      _$result = _$v ??
          _$Announcement._(
            id: id,
            status: status,
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'Announcement', 'title'),
            body: BuiltValueNullFieldError.checkNotNull(
                body, r'Announcement', 'body'),
            audienceType: BuiltValueNullFieldError.checkNotNull(
                audienceType, r'Announcement', 'audienceType'),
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
            r'Announcement', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
