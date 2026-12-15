// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_resource_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnum_PDF =
    const LearningResourceCreateResourceTypeEnum._('PDF');
const LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnum_IMAGE =
    const LearningResourceCreateResourceTypeEnum._('IMAGE');
const LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnum_TEXT =
    const LearningResourceCreateResourceTypeEnum._('TEXT');
const LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnum_LINK =
    const LearningResourceCreateResourceTypeEnum._('LINK');
const LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnum_VIDEO_LINK =
    const LearningResourceCreateResourceTypeEnum._('VIDEO_LINK');

LearningResourceCreateResourceTypeEnum
    _$learningResourceCreateResourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'PDF':
      return _$learningResourceCreateResourceTypeEnum_PDF;
    case 'IMAGE':
      return _$learningResourceCreateResourceTypeEnum_IMAGE;
    case 'TEXT':
      return _$learningResourceCreateResourceTypeEnum_TEXT;
    case 'LINK':
      return _$learningResourceCreateResourceTypeEnum_LINK;
    case 'VIDEO_LINK':
      return _$learningResourceCreateResourceTypeEnum_VIDEO_LINK;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LearningResourceCreateResourceTypeEnum>
    _$learningResourceCreateResourceTypeEnumValues = BuiltSet<
        LearningResourceCreateResourceTypeEnum>(const <LearningResourceCreateResourceTypeEnum>[
  _$learningResourceCreateResourceTypeEnum_PDF,
  _$learningResourceCreateResourceTypeEnum_IMAGE,
  _$learningResourceCreateResourceTypeEnum_TEXT,
  _$learningResourceCreateResourceTypeEnum_LINK,
  _$learningResourceCreateResourceTypeEnum_VIDEO_LINK,
]);

Serializer<LearningResourceCreateResourceTypeEnum>
    _$learningResourceCreateResourceTypeEnumSerializer =
    _$LearningResourceCreateResourceTypeEnumSerializer();

class _$LearningResourceCreateResourceTypeEnumSerializer
    implements PrimitiveSerializer<LearningResourceCreateResourceTypeEnum> {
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
  final Iterable<Type> types = const <Type>[
    LearningResourceCreateResourceTypeEnum
  ];
  @override
  final String wireName = 'LearningResourceCreateResourceTypeEnum';

  @override
  Object serialize(Serializers serializers,
          LearningResourceCreateResourceTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LearningResourceCreateResourceTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LearningResourceCreateResourceTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

abstract class LearningResourceCreateBuilder {
  void replace(LearningResourceCreate other);
  void update(void Function(LearningResourceCreateBuilder) updates);
  String? get academicYearId;
  set academicYearId(String? academicYearId);

  String? get subjectId;
  set subjectId(String? subjectId);

  String? get title;
  set title(String? title);

  String? get description;
  set description(String? description);

  LearningResourceCreateResourceTypeEnum? get resourceType;
  set resourceType(LearningResourceCreateResourceTypeEnum? resourceType);

  String? get fileId;
  set fileId(String? fileId);

  String? get externalUrl;
  set externalUrl(String? externalUrl);

  String? get chapterLabel;
  set chapterLabel(String? chapterLabel);

  ListBuilder<String> get targetSectionIds;
  set targetSectionIds(ListBuilder<String>? targetSectionIds);

  bool? get publishNow;
  set publishNow(bool? publishNow);
}

class _$$LearningResourceCreate extends $LearningResourceCreate {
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

  factory _$$LearningResourceCreate(
          [void Function($LearningResourceCreateBuilder)? updates]) =>
      ($LearningResourceCreateBuilder()..update(updates))._build();

  _$$LearningResourceCreate._(
      {required this.academicYearId,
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
  $LearningResourceCreate rebuild(
          void Function($LearningResourceCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $LearningResourceCreateBuilder toBuilder() =>
      $LearningResourceCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $LearningResourceCreate &&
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
    return (newBuiltValueToStringHelper(r'$LearningResourceCreate')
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

class $LearningResourceCreateBuilder
    implements
        Builder<$LearningResourceCreate, $LearningResourceCreateBuilder>,
        LearningResourceCreateBuilder {
  _$$LearningResourceCreate? _$v;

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

  $LearningResourceCreateBuilder() {
    $LearningResourceCreate._defaults(this);
  }

  $LearningResourceCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(covariant $LearningResourceCreate other) {
    _$v = other as _$$LearningResourceCreate;
  }

  @override
  void update(void Function($LearningResourceCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $LearningResourceCreate build() => _build();

  _$$LearningResourceCreate _build() {
    _$$LearningResourceCreate _$result;
    try {
      _$result = _$v ??
          _$$LearningResourceCreate._(
            academicYearId: BuiltValueNullFieldError.checkNotNull(
                academicYearId, r'$LearningResourceCreate', 'academicYearId'),
            subjectId: BuiltValueNullFieldError.checkNotNull(
                subjectId, r'$LearningResourceCreate', 'subjectId'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'$LearningResourceCreate', 'title'),
            description: description,
            resourceType: BuiltValueNullFieldError.checkNotNull(
                resourceType, r'$LearningResourceCreate', 'resourceType'),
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
            r'$LearningResourceCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
