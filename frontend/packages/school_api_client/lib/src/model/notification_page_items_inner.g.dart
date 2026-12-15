// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_page_items_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationPageItemsInner extends NotificationPageItemsInner {
  @override
  final String? id;
  @override
  final String? title;
  @override
  final String? body;
  @override
  final String? deepLink;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? readAt;

  factory _$NotificationPageItemsInner(
          [void Function(NotificationPageItemsInnerBuilder)? updates]) =>
      (NotificationPageItemsInnerBuilder()..update(updates))._build();

  _$NotificationPageItemsInner._(
      {this.id,
      this.title,
      this.body,
      this.deepLink,
      this.createdAt,
      this.readAt})
      : super._();
  @override
  NotificationPageItemsInner rebuild(
          void Function(NotificationPageItemsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NotificationPageItemsInnerBuilder toBuilder() =>
      NotificationPageItemsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationPageItemsInner &&
        id == other.id &&
        title == other.title &&
        body == other.body &&
        deepLink == other.deepLink &&
        createdAt == other.createdAt &&
        readAt == other.readAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jc(_$hash, deepLink.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, readAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotificationPageItemsInner')
          ..add('id', id)
          ..add('title', title)
          ..add('body', body)
          ..add('deepLink', deepLink)
          ..add('createdAt', createdAt)
          ..add('readAt', readAt))
        .toString();
  }
}

class NotificationPageItemsInnerBuilder
    implements
        Builder<NotificationPageItemsInner, NotificationPageItemsInnerBuilder> {
  _$NotificationPageItemsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  String? _deepLink;
  String? get deepLink => _$this._deepLink;
  set deepLink(String? deepLink) => _$this._deepLink = deepLink;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _readAt;
  DateTime? get readAt => _$this._readAt;
  set readAt(DateTime? readAt) => _$this._readAt = readAt;

  NotificationPageItemsInnerBuilder() {
    NotificationPageItemsInner._defaults(this);
  }

  NotificationPageItemsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _body = $v.body;
      _deepLink = $v.deepLink;
      _createdAt = $v.createdAt;
      _readAt = $v.readAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationPageItemsInner other) {
    _$v = other as _$NotificationPageItemsInner;
  }

  @override
  void update(void Function(NotificationPageItemsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NotificationPageItemsInner build() => _build();

  _$NotificationPageItemsInner _build() {
    final _$result = _$v ??
        _$NotificationPageItemsInner._(
          id: id,
          title: title,
          body: body,
          deepLink: deepLink,
          createdAt: createdAt,
          readAt: readAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
