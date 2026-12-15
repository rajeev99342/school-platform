// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_intent_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FileUploadIntentRequestPurposeEnum
    _$fileUploadIntentRequestPurposeEnum_LEARNING_RESOURCE =
    const FileUploadIntentRequestPurposeEnum._('LEARNING_RESOURCE');
const FileUploadIntentRequestPurposeEnum
    _$fileUploadIntentRequestPurposeEnum_ASSIGNMENT_SUBMISSION =
    const FileUploadIntentRequestPurposeEnum._('ASSIGNMENT_SUBMISSION');
const FileUploadIntentRequestPurposeEnum
    _$fileUploadIntentRequestPurposeEnum_PROFILE_DOCUMENT =
    const FileUploadIntentRequestPurposeEnum._('PROFILE_DOCUMENT');

FileUploadIntentRequestPurposeEnum _$fileUploadIntentRequestPurposeEnumValueOf(
    String name) {
  switch (name) {
    case 'LEARNING_RESOURCE':
      return _$fileUploadIntentRequestPurposeEnum_LEARNING_RESOURCE;
    case 'ASSIGNMENT_SUBMISSION':
      return _$fileUploadIntentRequestPurposeEnum_ASSIGNMENT_SUBMISSION;
    case 'PROFILE_DOCUMENT':
      return _$fileUploadIntentRequestPurposeEnum_PROFILE_DOCUMENT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FileUploadIntentRequestPurposeEnum>
    _$fileUploadIntentRequestPurposeEnumValues = BuiltSet<
        FileUploadIntentRequestPurposeEnum>(const <FileUploadIntentRequestPurposeEnum>[
  _$fileUploadIntentRequestPurposeEnum_LEARNING_RESOURCE,
  _$fileUploadIntentRequestPurposeEnum_ASSIGNMENT_SUBMISSION,
  _$fileUploadIntentRequestPurposeEnum_PROFILE_DOCUMENT,
]);

Serializer<FileUploadIntentRequestPurposeEnum>
    _$fileUploadIntentRequestPurposeEnumSerializer =
    _$FileUploadIntentRequestPurposeEnumSerializer();

class _$FileUploadIntentRequestPurposeEnumSerializer
    implements PrimitiveSerializer<FileUploadIntentRequestPurposeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LEARNING_RESOURCE': 'LEARNING_RESOURCE',
    'ASSIGNMENT_SUBMISSION': 'ASSIGNMENT_SUBMISSION',
    'PROFILE_DOCUMENT': 'PROFILE_DOCUMENT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LEARNING_RESOURCE': 'LEARNING_RESOURCE',
    'ASSIGNMENT_SUBMISSION': 'ASSIGNMENT_SUBMISSION',
    'PROFILE_DOCUMENT': 'PROFILE_DOCUMENT',
  };

  @override
  final Iterable<Type> types = const <Type>[FileUploadIntentRequestPurposeEnum];
  @override
  final String wireName = 'FileUploadIntentRequestPurposeEnum';

  @override
  Object serialize(
          Serializers serializers, FileUploadIntentRequestPurposeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FileUploadIntentRequestPurposeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FileUploadIntentRequestPurposeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FileUploadIntentRequest extends FileUploadIntentRequest {
  @override
  final String filename;
  @override
  final String mimeType;
  @override
  final int sizeBytes;
  @override
  final String? sha256;
  @override
  final FileUploadIntentRequestPurposeEnum purpose;

  factory _$FileUploadIntentRequest(
          [void Function(FileUploadIntentRequestBuilder)? updates]) =>
      (FileUploadIntentRequestBuilder()..update(updates))._build();

  _$FileUploadIntentRequest._(
      {required this.filename,
      required this.mimeType,
      required this.sizeBytes,
      this.sha256,
      required this.purpose})
      : super._();
  @override
  FileUploadIntentRequest rebuild(
          void Function(FileUploadIntentRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FileUploadIntentRequestBuilder toBuilder() =>
      FileUploadIntentRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FileUploadIntentRequest &&
        filename == other.filename &&
        mimeType == other.mimeType &&
        sizeBytes == other.sizeBytes &&
        sha256 == other.sha256 &&
        purpose == other.purpose;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, mimeType.hashCode);
    _$hash = $jc(_$hash, sizeBytes.hashCode);
    _$hash = $jc(_$hash, sha256.hashCode);
    _$hash = $jc(_$hash, purpose.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FileUploadIntentRequest')
          ..add('filename', filename)
          ..add('mimeType', mimeType)
          ..add('sizeBytes', sizeBytes)
          ..add('sha256', sha256)
          ..add('purpose', purpose))
        .toString();
  }
}

class FileUploadIntentRequestBuilder
    implements
        Builder<FileUploadIntentRequest, FileUploadIntentRequestBuilder> {
  _$FileUploadIntentRequest? _$v;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _mimeType;
  String? get mimeType => _$this._mimeType;
  set mimeType(String? mimeType) => _$this._mimeType = mimeType;

  int? _sizeBytes;
  int? get sizeBytes => _$this._sizeBytes;
  set sizeBytes(int? sizeBytes) => _$this._sizeBytes = sizeBytes;

  String? _sha256;
  String? get sha256 => _$this._sha256;
  set sha256(String? sha256) => _$this._sha256 = sha256;

  FileUploadIntentRequestPurposeEnum? _purpose;
  FileUploadIntentRequestPurposeEnum? get purpose => _$this._purpose;
  set purpose(FileUploadIntentRequestPurposeEnum? purpose) =>
      _$this._purpose = purpose;

  FileUploadIntentRequestBuilder() {
    FileUploadIntentRequest._defaults(this);
  }

  FileUploadIntentRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filename = $v.filename;
      _mimeType = $v.mimeType;
      _sizeBytes = $v.sizeBytes;
      _sha256 = $v.sha256;
      _purpose = $v.purpose;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FileUploadIntentRequest other) {
    _$v = other as _$FileUploadIntentRequest;
  }

  @override
  void update(void Function(FileUploadIntentRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FileUploadIntentRequest build() => _build();

  _$FileUploadIntentRequest _build() {
    final _$result = _$v ??
        _$FileUploadIntentRequest._(
          filename: BuiltValueNullFieldError.checkNotNull(
              filename, r'FileUploadIntentRequest', 'filename'),
          mimeType: BuiltValueNullFieldError.checkNotNull(
              mimeType, r'FileUploadIntentRequest', 'mimeType'),
          sizeBytes: BuiltValueNullFieldError.checkNotNull(
              sizeBytes, r'FileUploadIntentRequest', 'sizeBytes'),
          sha256: sha256,
          purpose: BuiltValueNullFieldError.checkNotNull(
              purpose, r'FileUploadIntentRequest', 'purpose'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
