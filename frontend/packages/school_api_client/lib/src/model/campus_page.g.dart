// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CampusPage extends CampusPage {
  @override
  final BuiltList<Campus> items;
  @override
  final PageMeta page;

  factory _$CampusPage([void Function(CampusPageBuilder)? updates]) =>
      (CampusPageBuilder()..update(updates))._build();

  _$CampusPage._({required this.items, required this.page}) : super._();
  @override
  CampusPage rebuild(void Function(CampusPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CampusPageBuilder toBuilder() => CampusPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CampusPage && items == other.items && page == other.page;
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
    return (newBuiltValueToStringHelper(r'CampusPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class CampusPageBuilder implements Builder<CampusPage, CampusPageBuilder> {
  _$CampusPage? _$v;

  ListBuilder<Campus>? _items;
  ListBuilder<Campus> get items => _$this._items ??= ListBuilder<Campus>();
  set items(ListBuilder<Campus>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  CampusPageBuilder() {
    CampusPage._defaults(this);
  }

  CampusPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _page = $v.page.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CampusPage other) {
    _$v = other as _$CampusPage;
  }

  @override
  void update(void Function(CampusPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CampusPage build() => _build();

  _$CampusPage _build() {
    _$CampusPage _$result;
    try {
      _$result = _$v ??
          _$CampusPage._(
            items: items.build(),
            page: page.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
        _$failedField = 'page';
        page.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CampusPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
