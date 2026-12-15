// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_resource_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LearningResourcePage extends LearningResourcePage {
  @override
  final BuiltList<LearningResource>? items;
  @override
  final PageMeta? page;

  factory _$LearningResourcePage(
          [void Function(LearningResourcePageBuilder)? updates]) =>
      (LearningResourcePageBuilder()..update(updates))._build();

  _$LearningResourcePage._({this.items, this.page}) : super._();
  @override
  LearningResourcePage rebuild(
          void Function(LearningResourcePageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LearningResourcePageBuilder toBuilder() =>
      LearningResourcePageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LearningResourcePage &&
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
    return (newBuiltValueToStringHelper(r'LearningResourcePage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class LearningResourcePageBuilder
    implements Builder<LearningResourcePage, LearningResourcePageBuilder> {
  _$LearningResourcePage? _$v;

  ListBuilder<LearningResource>? _items;
  ListBuilder<LearningResource> get items =>
      _$this._items ??= ListBuilder<LearningResource>();
  set items(ListBuilder<LearningResource>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  LearningResourcePageBuilder() {
    LearningResourcePage._defaults(this);
  }

  LearningResourcePageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items?.toBuilder();
      _page = $v.page?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LearningResourcePage other) {
    _$v = other as _$LearningResourcePage;
  }

  @override
  void update(void Function(LearningResourcePageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LearningResourcePage build() => _build();

  _$LearningResourcePage _build() {
    _$LearningResourcePage _$result;
    try {
      _$result = _$v ??
          _$LearningResourcePage._(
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
            r'LearningResourcePage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
