// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_year_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcademicYearPage extends AcademicYearPage {
  @override
  final BuiltList<AcademicYear> items;
  @override
  final PageMeta page;

  factory _$AcademicYearPage(
          [void Function(AcademicYearPageBuilder)? updates]) =>
      (AcademicYearPageBuilder()..update(updates))._build();

  _$AcademicYearPage._({required this.items, required this.page}) : super._();
  @override
  AcademicYearPage rebuild(void Function(AcademicYearPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AcademicYearPageBuilder toBuilder() =>
      AcademicYearPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcademicYearPage &&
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
    return (newBuiltValueToStringHelper(r'AcademicYearPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class AcademicYearPageBuilder
    implements Builder<AcademicYearPage, AcademicYearPageBuilder> {
  _$AcademicYearPage? _$v;

  ListBuilder<AcademicYear>? _items;
  ListBuilder<AcademicYear> get items =>
      _$this._items ??= ListBuilder<AcademicYear>();
  set items(ListBuilder<AcademicYear>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  AcademicYearPageBuilder() {
    AcademicYearPage._defaults(this);
  }

  AcademicYearPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _page = $v.page.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcademicYearPage other) {
    _$v = other as _$AcademicYearPage;
  }

  @override
  void update(void Function(AcademicYearPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcademicYearPage build() => _build();

  _$AcademicYearPage _build() {
    _$AcademicYearPage _$result;
    try {
      _$result = _$v ??
          _$AcademicYearPage._(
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
            r'AcademicYearPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
