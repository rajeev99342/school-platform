// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StudentPage extends StudentPage {
  @override
  final BuiltList<Student>? items;
  @override
  final PageMeta? page;

  factory _$StudentPage([void Function(StudentPageBuilder)? updates]) =>
      (StudentPageBuilder()..update(updates))._build();

  _$StudentPage._({this.items, this.page}) : super._();
  @override
  StudentPage rebuild(void Function(StudentPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentPageBuilder toBuilder() => StudentPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentPage && items == other.items && page == other.page;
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
    return (newBuiltValueToStringHelper(r'StudentPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class StudentPageBuilder implements Builder<StudentPage, StudentPageBuilder> {
  _$StudentPage? _$v;

  ListBuilder<Student>? _items;
  ListBuilder<Student> get items => _$this._items ??= ListBuilder<Student>();
  set items(ListBuilder<Student>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  StudentPageBuilder() {
    StudentPage._defaults(this);
  }

  StudentPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items?.toBuilder();
      _page = $v.page?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentPage other) {
    _$v = other as _$StudentPage;
  }

  @override
  void update(void Function(StudentPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentPage build() => _build();

  _$StudentPage _build() {
    _$StudentPage _$result;
    try {
      _$result = _$v ??
          _$StudentPage._(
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
            r'StudentPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
