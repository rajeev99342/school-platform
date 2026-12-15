// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StaffPage extends StaffPage {
  @override
  final BuiltList<Staff>? items;
  @override
  final PageMeta? page;

  factory _$StaffPage([void Function(StaffPageBuilder)? updates]) =>
      (StaffPageBuilder()..update(updates))._build();

  _$StaffPage._({this.items, this.page}) : super._();
  @override
  StaffPage rebuild(void Function(StaffPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StaffPageBuilder toBuilder() => StaffPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StaffPage && items == other.items && page == other.page;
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
    return (newBuiltValueToStringHelper(r'StaffPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class StaffPageBuilder implements Builder<StaffPage, StaffPageBuilder> {
  _$StaffPage? _$v;

  ListBuilder<Staff>? _items;
  ListBuilder<Staff> get items => _$this._items ??= ListBuilder<Staff>();
  set items(ListBuilder<Staff>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  StaffPageBuilder() {
    StaffPage._defaults(this);
  }

  StaffPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items?.toBuilder();
      _page = $v.page?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StaffPage other) {
    _$v = other as _$StaffPage;
  }

  @override
  void update(void Function(StaffPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StaffPage build() => _build();

  _$StaffPage _build() {
    _$StaffPage _$result;
    try {
      _$result = _$v ??
          _$StaffPage._(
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
            r'StaffPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
