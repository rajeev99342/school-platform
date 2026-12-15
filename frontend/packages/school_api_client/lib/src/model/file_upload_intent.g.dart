// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_upload_intent.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FileUploadIntentHttpMethodEnum _$fileUploadIntentHttpMethodEnum_PUT =
    const FileUploadIntentHttpMethodEnum._('PUT');

FileUploadIntentHttpMethodEnum _$fileUploadIntentHttpMethodEnumValueOf(
    String name) {
  switch (name) {
    case 'PUT':
      return _$fileUploadIntentHttpMethodEnum_PUT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FileUploadIntentHttpMethodEnum>
    _$fileUploadIntentHttpMethodEnumValues = BuiltSet<
        FileUploadIntentHttpMethodEnum>(const <FileUploadIntentHttpMethodEnum>[
  _$fileUploadIntentHttpMethodEnum_PUT,
]);

Serializer<FileUploadIntentHttpMethodEnum>
    _$fileUploadIntentHttpMethodEnumSerializer =
    _$FileUploadIntentHttpMethodEnumSerializer();

class _$FileUploadIntentHttpMethodEnumSerializer
    implements PrimitiveSerializer<FileUploadIntentHttpMethodEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PUT': 'PUT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PUT': 'PUT',
  };

  @override
  final Iterable<Type> types = const <Type>[FileUploadIntentHttpMethodEnum];
  @override
  final String wireName = 'FileUploadIntentHttpMethodEnum';

  @override
  Object serialize(
          Serializers serializers, FileUploadIntentHttpMethodEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FileUploadIntentHttpMethodEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FileUploadIntentHttpMethodEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FileUploadIntent extends FileUploadIntent {
  @override
  final String? fileId;
  @override
  final String? uploadUrl;
  @override
  final FileUploadIntentHttpMethodEnum? httpMethod;
  @override
  final BuiltMap<String, String>? requiredHeaders;
  @override
  final DateTime? expiresAt;

  factory _$FileUploadIntent(
          [void Function(FileUploadIntentBuilder)? updates]) =>
      (FileUploadIntentBuilder()..update(updates))._build();

  _$FileUploadIntent._(
      {this.fileId,
      this.uploadUrl,
      this.httpMethod,
      this.requiredHeaders,
      this.expiresAt})
      : super._();
  @override
  FileUploadIntent rebuild(void Function(FileUploadIntentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FileUploadIntentBuilder toBuilder() =>
      FileUploadIntentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FileUploadIntent &&
        fileId == other.fileId &&
        uploadUrl == other.uploadUrl &&
        httpMethod == other.httpMethod &&
        requiredHeaders == other.requiredHeaders &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fileId.hashCode);
    _$hash = $jc(_$hash, uploadUrl.hashCode);
    _$hash = $jc(_$hash, httpMethod.hashCode);
    _$hash = $jc(_$hash, requiredHeaders.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FileUploadIntent')
          ..add('fileId', fileId)
          ..add('uploadUrl', uploadUrl)
          ..add('httpMethod', httpMethod)
          ..add('requiredHeaders', requiredHeaders)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class FileUploadIntentBuilder
    implements Builder<FileUploadIntent, FileUploadIntentBuilder> {
  _$FileUploadIntent? _$v;

  String? _fileId;
  String? get fileId => _$this._fileId;
  set fileId(String? fileId) => _$this._fileId = fileId;

  String? _uploadUrl;
  String? get uploadUrl => _$this._uploadUrl;
  set uploadUrl(String? uploadUrl) => _$this._uploadUrl = uploadUrl;

  FileUploadIntentHttpMethodEnum? _httpMethod;
  FileUploadIntentHttpMethodEnum? get httpMethod => _$this._httpMethod;
  set httpMethod(FileUploadIntentHttpMethodEnum? httpMethod) =>
      _$this._httpMethod = httpMethod;

  MapBuilder<String, String>? _requiredHeaders;
  MapBuilder<String, String> get requiredHeaders =>
      _$this._requiredHeaders ??= MapBuilder<String, String>();
  set requiredHeaders(MapBuilder<String, String>? requiredHeaders) =>
      _$this._requiredHeaders = requiredHeaders;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  FileUploadIntentBuilder() {
    FileUploadIntent._defaults(this);
  }

  FileUploadIntentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fileId = $v.fileId;
      _uploadUrl = $v.uploadUrl;
      _httpMethod = $v.httpMethod;
      _requiredHeaders = $v.requiredHeaders?.toBuilder();
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FileUploadIntent other) {
    _$v = other as _$FileUploadIntent;
  }

  @override
  void update(void Function(FileUploadIntentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FileUploadIntent build() => _build();

  _$FileUploadIntent _build() {
    _$FileUploadIntent _$result;
    try {
      _$result = _$v ??
          _$FileUploadIntent._(
            fileId: fileId,
            uploadUrl: uploadUrl,
            httpMethod: httpMethod,
            requiredHeaders: _requiredHeaders?.build(),
            expiresAt: expiresAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'requiredHeaders';
        _requiredHeaders?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'FileUploadIntent', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
