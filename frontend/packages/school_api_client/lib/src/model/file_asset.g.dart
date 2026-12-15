// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_asset.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FileAssetScanStatusEnum _$fileAssetScanStatusEnum_PENDING =
    const FileAssetScanStatusEnum._('PENDING');
const FileAssetScanStatusEnum _$fileAssetScanStatusEnum_CLEAN =
    const FileAssetScanStatusEnum._('CLEAN');
const FileAssetScanStatusEnum _$fileAssetScanStatusEnum_REJECTED =
    const FileAssetScanStatusEnum._('REJECTED');

FileAssetScanStatusEnum _$fileAssetScanStatusEnumValueOf(String name) {
  switch (name) {
    case 'PENDING':
      return _$fileAssetScanStatusEnum_PENDING;
    case 'CLEAN':
      return _$fileAssetScanStatusEnum_CLEAN;
    case 'REJECTED':
      return _$fileAssetScanStatusEnum_REJECTED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FileAssetScanStatusEnum> _$fileAssetScanStatusEnumValues =
    BuiltSet<FileAssetScanStatusEnum>(const <FileAssetScanStatusEnum>[
  _$fileAssetScanStatusEnum_PENDING,
  _$fileAssetScanStatusEnum_CLEAN,
  _$fileAssetScanStatusEnum_REJECTED,
]);

Serializer<FileAssetScanStatusEnum> _$fileAssetScanStatusEnumSerializer =
    _$FileAssetScanStatusEnumSerializer();

class _$FileAssetScanStatusEnumSerializer
    implements PrimitiveSerializer<FileAssetScanStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PENDING': 'PENDING',
    'CLEAN': 'CLEAN',
    'REJECTED': 'REJECTED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PENDING': 'PENDING',
    'CLEAN': 'CLEAN',
    'REJECTED': 'REJECTED',
  };

  @override
  final Iterable<Type> types = const <Type>[FileAssetScanStatusEnum];
  @override
  final String wireName = 'FileAssetScanStatusEnum';

  @override
  Object serialize(Serializers serializers, FileAssetScanStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FileAssetScanStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FileAssetScanStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FileAsset extends FileAsset {
  @override
  final String? id;
  @override
  final String? filename;
  @override
  final String? mimeType;
  @override
  final int? sizeBytes;
  @override
  final FileAssetScanStatusEnum? scanStatus;
  @override
  final String? status;

  factory _$FileAsset([void Function(FileAssetBuilder)? updates]) =>
      (FileAssetBuilder()..update(updates))._build();

  _$FileAsset._(
      {this.id,
      this.filename,
      this.mimeType,
      this.sizeBytes,
      this.scanStatus,
      this.status})
      : super._();
  @override
  FileAsset rebuild(void Function(FileAssetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FileAssetBuilder toBuilder() => FileAssetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FileAsset &&
        id == other.id &&
        filename == other.filename &&
        mimeType == other.mimeType &&
        sizeBytes == other.sizeBytes &&
        scanStatus == other.scanStatus &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, mimeType.hashCode);
    _$hash = $jc(_$hash, sizeBytes.hashCode);
    _$hash = $jc(_$hash, scanStatus.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FileAsset')
          ..add('id', id)
          ..add('filename', filename)
          ..add('mimeType', mimeType)
          ..add('sizeBytes', sizeBytes)
          ..add('scanStatus', scanStatus)
          ..add('status', status))
        .toString();
  }
}

class FileAssetBuilder implements Builder<FileAsset, FileAssetBuilder> {
  _$FileAsset? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _mimeType;
  String? get mimeType => _$this._mimeType;
  set mimeType(String? mimeType) => _$this._mimeType = mimeType;

  int? _sizeBytes;
  int? get sizeBytes => _$this._sizeBytes;
  set sizeBytes(int? sizeBytes) => _$this._sizeBytes = sizeBytes;

  FileAssetScanStatusEnum? _scanStatus;
  FileAssetScanStatusEnum? get scanStatus => _$this._scanStatus;
  set scanStatus(FileAssetScanStatusEnum? scanStatus) =>
      _$this._scanStatus = scanStatus;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  FileAssetBuilder() {
    FileAsset._defaults(this);
  }

  FileAssetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _filename = $v.filename;
      _mimeType = $v.mimeType;
      _sizeBytes = $v.sizeBytes;
      _scanStatus = $v.scanStatus;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FileAsset other) {
    _$v = other as _$FileAsset;
  }

  @override
  void update(void Function(FileAssetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FileAsset build() => _build();

  _$FileAsset _build() {
    final _$result = _$v ??
        _$FileAsset._(
          id: id,
          filename: filename,
          mimeType: mimeType,
          sizeBytes: sizeBytes,
          scanStatus: scanStatus,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
