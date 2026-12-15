// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AnnouncementPage extends AnnouncementPage {
  @override
  final BuiltList<Announcement>? items;
  @override
  final PageMeta? page;

  factory _$AnnouncementPage(
          [void Function(AnnouncementPageBuilder)? updates]) =>
      (AnnouncementPageBuilder()..update(updates))._build();

  _$AnnouncementPage._({this.items, this.page}) : super._();
  @override
  AnnouncementPage rebuild(void Function(AnnouncementPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AnnouncementPageBuilder toBuilder() =>
      AnnouncementPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AnnouncementPage &&
        items == other.items &&
        page == other.page;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AnnouncementPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class AnnouncementPageBuilder
    implements Builder<AnnouncementPage, AnnouncementPageBuilder> {
  _$AnnouncementPage? _$v;

  ListBuilder<Announcement>? _items;
  ListBuilder<Announcement> get items =>
      _$this._items ??= ListBuilder<Announcement>();
  set items(ListBuilder<Announcement>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  AnnouncementPageBuilder() {
    AnnouncementPage._defaults(this);
  }

  AnnouncementPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items?.toBuilder();
      _page = $v.page?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AnnouncementPage other) {
    _$v = other as _$AnnouncementPage;
  }

  @override
  void update(void Function(AnnouncementPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AnnouncementPage build() => _build();

  _$AnnouncementPage _build() {
    _$AnnouncementPage _$result;
    try {
      _$result = _$v ??
          _$AnnouncementPage._(
            items: _items?.build(),
            page: _page?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
        _$failedField = 'page';
        _page?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AnnouncementPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
