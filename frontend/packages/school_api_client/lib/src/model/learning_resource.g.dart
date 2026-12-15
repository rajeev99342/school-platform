// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LearningResourceResourceTypeEnum _$learningResourceResourceTypeEnum_PDF =
    const LearningResourceResourceTypeEnum._('PDF');
const LearningResourceResourceTypeEnum
    _$learningResourceResourceTypeEnum_IMAGE =
    const LearningResourceResourceTypeEnum._('IMAGE');
const LearningResourceResourceTypeEnum _$learningResourceResourceTypeEnum_TEXT =
    const LearningResourceResourceTypeEnum._('TEXT');
const LearningResourceResourceTypeEnum _$learningResourceResourceTypeEnum_LINK =
    const LearningResourceResourceTypeEnum._('LINK');
const LearningResourceResourceTypeEnum
    _$learningResourceResourceTypeEnum_VIDEO_LINK =
    const LearningResourceResourceTypeEnum._('VIDEO_LINK');

LearningResourceResourceTypeEnum _$learningResourceResourceTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'PDF':
      return _$learningResourceResourceTypeEnum_PDF;
    case 'IMAGE':
      return _$learningResourceResourceTypeEnum_IMAGE;
    case 'TEXT':
      return _$learningResourceResourceTypeEnum_TEXT;
    case 'LINK':
      return _$learningResourceResourceTypeEnum_LINK;
    case 'VIDEO_LINK':
      return _$learningResourceResourceTypeEnum_VIDEO_LINK;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LearningResourceResourceTypeEnum>
    _$learningResourceResourceTypeEnumValues = BuiltSet<
        LearningResourceResourceTypeEnum>(const <LearningResourceResourceTypeEnum>[
  _$learningResourceResourceTypeEnum_PDF,
  _$learningResourceResourceTypeEnum_IMAGE,
  _$learningResourceResourceTypeEnum_TEXT,
  _$learningResourceResourceTypeEnum_LINK,
  _$learningResourceResourceTypeEnum_VIDEO_LINK,
]);

Serializer<LearningResourceResourceTypeEnum>
    _$learningResourceResourceTypeEnumSerializer =
    _$LearningResourceResourceTypeEnumSerializer();

class _$LearningResourceResourceTypeEnumSerializer
    implements PrimitiveSerializer<LearningResourceResourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PDF': 'PDF',
    'IMAGE': 'IMAGE',
    'TEXT': 'TEXT',
    'LINK': 'LINK',
    'VIDEO_LINK': 'VIDEO_LINK',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PDF': 'PDF',
    'IMAGE': 'IMAGE',
    'TEXT': 'TEXT',
    'LINK': 'LINK',
    'VIDEO_LINK': 'VIDEO_LINK',
  };

  @override
  final Iterable<Type> types = const <Type>[LearningResourceResourceTypeEnum];
  @override
  final String wireName = 'LearningResourceResourceTypeEnum';

  @override
  Object serialize(
          Serializers serializers, LearningResourceResourceTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LearningResourceResourceTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LearningResourceResourceTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$LearningResource extends LearningResource {
  @override
  final DateTime? createdAt;
  @override
  final String? id;
  @override
  final String? uploadedBy;
  @override
  final String? status;
  @override
  final String academicYearId;
  @override
  final String subjectId;
  @override
  final String title;
  @override
  final String? description;
  @override
  final LearningResourceCreateResourceTypeEnum resourceType;
  @override
  final String? fileId;
  @override
  final String? externalUrl;
  @override
  final String? chapterLabel;
  @override
  final BuiltList<String> targetSectionIds;
  @override
  final bool? publishNow;

  factory _$LearningResource(
          [void Function(LearningResourceBuilder)? updates]) =>
      (LearningResourceBuilder()..update(updates))._build();

  _$LearningResource._(
      {this.createdAt,
      this.id,
      this.uploadedBy,
      this.status,
      required this.academicYearId,
      required this.subjectId,
      required this.title,
      this.description,
      required this.resourceType,
      this.fileId,
      this.externalUrl,
      this.chapterLabel,
      required this.targetSectionIds,
      this.publishNow})
      : super._();
  @override
  LearningResource rebuild(void Function(LearningResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LearningResourceBuilder toBuilder() =>
      LearningResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LearningResource &&
        createdAt == other.createdAt &&
        id == other.id &&
        uploadedBy == other.uploadedBy &&
        status == other.status &&
        academicYearId == other.academicYearId &&
        subjectId == other.subjectId &&
        title == other.title &&
        description == other.description &&
        resourceType == other.resourceType &&
        fileId == other.fileId &&
        externalUrl == other.externalUrl &&
        chapterLabel == other.chapterLabel &&
        targetSectionIds == other.targetSectionIds &&
        publishNow == other.publishNow;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, uploadedBy.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, resourceType.hashCode);
    _$hash = $jc(_$hash, fileId.hashCode);
    _$hash = $jc(_$hash, externalUrl.hashCode);
    _$hash = $jc(_$hash, chapterLabel.hashCode);
    _$hash = $jc(_$hash, targetSectionIds.hashCode);
    _$hash = $jc(_$hash, publishNow.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LearningResource')
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('uploadedBy', uploadedBy)
          ..add('status', status)
          ..add('academicYearId', academicYearId)
          ..add('subjectId', subjectId)
          ..add('title', title)
          ..add('description', description)
          ..add('resourceType', resourceType)
          ..add('fileId', fileId)
          ..add('externalUrl', externalUrl)
          ..add('chapterLabel', chapterLabel)
          ..add('targetSectionIds', targetSectionIds)
          ..add('publishNow', publishNow))
        .toString();
  }
}

class LearningResourceBuilder
    implements
        Builder<LearningResource, LearningResourceBuilder>,
        LearningResourceCreateBuilder {
  _$LearningResource? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(covariant DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _uploadedBy;
  String? get uploadedBy => _$this._uploadedBy;
  set uploadedBy(covariant String? uploadedBy) =>
      _$this._uploadedBy = uploadedBy;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(covariant String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(covariant String? subjectId) => _$this._subjectId = subjectId;

  String? _title;
  String? get title => _$this._title;
  set title(covariant String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(covariant String? description) =>
      _$this._description = description;

  LearningResourceCreateResourceTypeEnum? _resourceType;
  LearningResourceCreateResourceTypeEnum? get resourceType =>
      _$this._resourceType;
  set resourceType(
          covariant LearningResourceCreateResourceTypeEnum? resourceType) =>
      _$this._resourceType = resourceType;

  String? _fileId;
  String? get fileId => _$this._fileId;
  set fileId(covariant String? fileId) => _$this._fileId = fileId;

  String? _externalUrl;
  String? get externalUrl => _$this._externalUrl;
  set externalUrl(covariant String? externalUrl) =>
      _$this._externalUrl = externalUrl;

  String? _chapterLabel;
  String? get chapterLabel => _$this._chapterLabel;
  set chapterLabel(covariant String? chapterLabel) =>
      _$this._chapterLabel = chapterLabel;

  ListBuilder<String>? _targetSectionIds;
  ListBuilder<String> get targetSectionIds =>
      _$this._targetSectionIds ??= ListBuilder<String>();
  set targetSectionIds(covariant ListBuilder<String>? targetSectionIds) =>
      _$this._targetSectionIds = targetSectionIds;

  bool? _publishNow;
  bool? get publishNow => _$this._publishNow;
  set publishNow(covariant bool? publishNow) => _$this._publishNow = publishNow;

  LearningResourceBuilder() {
    LearningResource._defaults(this);
  }

  LearningResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _id = $v.id;
      _uploadedBy = $v.uploadedBy;
      _status = $v.status;
      _academicYearId = $v.academicYearId;
      _subjectId = $v.subjectId;
      _title = $v.title;
      _description = $v.description;
      _resourceType = $v.resourceType;
      _fileId = $v.fileId;
      _externalUrl = $v.externalUrl;
      _chapterLabel = $v.chapterLabel;
      _targetSectionIds = $v.targetSectionIds.toBuilder();
      _publishNow = $v.publishNow;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant LearningResource other) {
    _$v = other as _$LearningResource;
  }

  @override
  void update(void Function(LearningResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LearningResource build() => _build();

  _$LearningResource _build() {
    _$LearningResource _$result;
    try {
      _$result = _$v ??
          _$LearningResource._(
            createdAt: createdAt,
            id: id,
            uploadedBy: uploadedBy,
            status: status,
            academicYearId: BuiltValueNullFieldError.checkNotNull(
                academicYearId, r'LearningResource', 'academicYearId'),
            subjectId: BuiltValueNullFieldError.checkNotNull(
                subjectId, r'LearningResource', 'subjectId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'LearningResource', 'title'),
            description: description,
            resourceType: BuiltValueNullFieldError.checkNotNull(
                resourceType, r'LearningResource', 'resourceType'),
            fileId: fileId,
            externalUrl: externalUrl,
            chapterLabel: chapterLabel,
            targetSectionIds: targetSectionIds.build(),
            publishNow: publishNow,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targetSectionIds';
        targetSectionIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'LearningResource', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
