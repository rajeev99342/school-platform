// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionPage extends QuestionPage {
  @override
  final BuiltList<Question>? items;
  @override
  final PageMeta? page;

  factory _$QuestionPage([void Function(QuestionPageBuilder)? updates]) =>
      (QuestionPageBuilder()..update(updates))._build();

  _$QuestionPage._({this.items, this.page}) : super._();
  @override
  QuestionPage rebuild(void Function(QuestionPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  QuestionPageBuilder toBuilder() => QuestionPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionPage && items == other.items && page == other.page;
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
    return (newBuiltValueToStringHelper(r'QuestionPage')
          ..add('items', items)
          ..add('page', page))
        .toString();
  }
}

class QuestionPageBuilder
    implements Builder<QuestionPage, QuestionPageBuilder> {
  _$QuestionPage? _$v;

  ListBuilder<Question>? _items;
  ListBuilder<Question> get items => _$this._items ??= ListBuilder<Question>();
  set items(ListBuilder<Question>? items) => _$this._items = items;

  PageMetaBuilder? _page;
  PageMetaBuilder get page => _$this._page ??= PageMetaBuilder();
  set page(PageMetaBuilder? page) => _$this._page = page;

  QuestionPageBuilder() {
    QuestionPage._defaults(this);
  }

  QuestionPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items?.toBuilder();
      _page = $v.page?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionPage other) {
    _$v = other as _$QuestionPage;
  }

  @override
  void update(void Function(QuestionPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionPage build() => _build();

  _$QuestionPage _build() {
    _$QuestionPage _$result;
    try {
      _$result = _$v ??
          _$QuestionPage._(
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
            r'QuestionPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
