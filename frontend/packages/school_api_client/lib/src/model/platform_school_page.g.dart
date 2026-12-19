// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_school_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlatformSchoolPage extends PlatformSchoolPage {
  @override
  final BuiltList<PlatformSchool> items;
  @override
  final PageMeta page;

  factory _$PlatformSchoolPage(
          [void Function(PlatformSchoolPageBuilder)? updates]) =>
      (PlatformSchoolPageBuilder()..update(updates))._build();

  _$PlatformSchoolPage._({required this.items, required this.page}) : super._();
  @override
  PlatformSchoolPage rebuild(
          void Function(PlatformSchoolPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlatformSchoolPageBuilder toBuilder() =>
      PlatformSchoolPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlatformSchoolPage &&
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
    return (newBuiltValueToStringHelper(r'PlatformSchoolPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class PlatformSchoolPageBuilder
    implements Builder<PlatformSchoolPage, PlatformSchoolPageBuilder> {
  _$PlatformSchoolPage? _$v;

  ListBuilder<PlatformSchool>? _items;
  ListBuilder<PlatformSchool> get items =>
      _$this._items ??= ListBuilder<PlatformSchool>();
  set items(ListBuilder<PlatformSchool>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  PlatformSchoolPageBuilder() {
    PlatformSchoolPage._defaults(this);
  }

  PlatformSchoolPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _page = $v.page.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlatformSchoolPage other) {
    _$v = other as _$PlatformSchoolPage;
  }

  @override
  void update(void Function(PlatformSchoolPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlatformSchoolPage build() => _build();

  _$PlatformSchoolPage _build() {
    _$PlatformSchoolPage _$result;
    try {
      _$result = _$v ??
          _$PlatformSchoolPage._(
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
            r'PlatformSchoolPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
