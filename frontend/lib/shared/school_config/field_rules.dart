import '../../core/l10n/strings.dart';

/// Client-side mirrors of the server's field rules (ADR-027, contract
/// 1.2.0). They give early feedback only: the server stays authoritative.
/// Every rule returns an error message, or null when the value is fine.
/// Empty values are handled by the callers (they mean "unset" or "clear").
abstract final class FieldRules {
  static final RegExp _udise = RegExp(r'^[0-9]{11}$');
  static final RegExp _pin = RegExp(r'^[1-9][0-9]{5}$');
  static final RegExp _e164 = RegExp(r'^\+[1-9][0-9]{7,14}$');
  static final RegExp _indianMobile = RegExp(r'^[6-9][0-9]{9}$');
  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _httpUrl = RegExp(r'^https?://[^\s]+$');
  static final RegExp _httpsUrl = RegExp(r'^https://[^\s]+$');
  static final RegExp _campusCode = RegExp(r'^[A-Z0-9][A-Z0-9-]{1,19}$');
  static final RegExp _separators = RegExp(r'[\s-]');
  static final RegExp _schoolCode = RegExp(
    r'^[A-Z0-9][A-Z0-9-]{2,18}[A-Z0-9]$',
  );
  static final RegExp _letter = RegExp(r'[A-Z]');

  /// Prefix of the temporary codes issued at school creation (ADR-028).
  static const String temporarySchoolCodePrefix = 'TMP-';

  /// Words a permanent school code may not be (ADR-029).
  static const Set<String> reservedSchoolCodes = <String>{
    'ADMIN',
    'PLATFORM',
    'SYSTEM',
    'SUPPORT',
    'ROOT',
    'API',
    'TEST',
    'DEMO',
    'NULL',
    'NONE',
  };

  /// Text that is stored as sent: never only spaces, never padded (values
  /// are not trimmed, ADR-015), at most [max] characters.
  static String? text(String value, {required int max}) {
    if (value.trim().isEmpty) {
      return Strings.errBlank;
    }
    if (value.trim() != value) {
      return Strings.errEdgeSpaces;
    }
    if (value.length > max) {
      return Strings.errMaxLength(max);
    }
    return null;
  }

  /// School name: 2 to 200 characters, no leading or trailing spaces.
  static String? schoolName(String value) {
    if (value.isEmpty) {
      return Strings.errRequired;
    }
    final String? basic = text(value, max: 200);
    if (basic != null) {
      return basic;
    }
    return value.length < 2 ? Strings.errNameLength : null;
  }

  static String? udiseCode(String value) =>
      _udise.hasMatch(value) ? null : Strings.errUdise;

  static String? establishedYear(String value, {required int currentYear}) {
    final int? year = int.tryParse(value);
    if (year == null ||
        !RegExp(r'^[0-9]{4}$').hasMatch(value) ||
        year < 1800 ||
        year > currentYear) {
      return Strings.errYear(currentYear);
    }
    return null;
  }

  /// The E.164 form of [value]: a 10-digit Indian mobile number gets +91;
  /// a `+` number is kept. Spaces and hyphens are removed. Returns null
  /// when the value is neither.
  static String? normalizePhone(String value) {
    final String compact = value.replaceAll(_separators, '');
    if (_indianMobile.hasMatch(compact)) {
      return '+91$compact';
    }
    return _e164.hasMatch(compact) ? compact : null;
  }

  static String? phone(String value) =>
      normalizePhone(value) == null ? Strings.errPhone : null;

  static String? email(String value) {
    if (value.length > 254 || !_email.hasMatch(value)) {
      return Strings.errEmail;
    }
    return null;
  }

  static String? website(String value) {
    if (value.length > 255 || !_httpUrl.hasMatch(value)) {
      return Strings.errWebsite;
    }
    return null;
  }

  static String? mapUrl(String value) {
    if (value.length > 500 || !_httpsUrl.hasMatch(value)) {
      return Strings.errMapUrl;
    }
    return null;
  }

  static String? pinCode(String value) =>
      _pin.hasMatch(value) ? null : Strings.errPinCode;

  static String? campusCode(String value) =>
      _campusCode.hasMatch(value) ? null : Strings.errCampusCode;

  /// The permanent school code (ADR-029): 4 to 20 upper-case letters,
  /// digits and hyphens, starting and ending with a letter or digit, no
  /// `--`, at least one letter, no `TMP-` prefix, not a reserved word. Never
  /// trimmed or upper-cased here: the input formatter upper-cases as typed.
  static String? schoolCode(String value) {
    if (value.isEmpty) {
      return Strings.errRequired;
    }
    if (!_schoolCode.hasMatch(value)) {
      return Strings.errSchoolCodeFormat;
    }
    if (value.contains('--')) {
      return Strings.errSchoolCodeDoubleHyphen;
    }
    if (!_letter.hasMatch(value)) {
      return Strings.errSchoolCodeLetter;
    }
    if (value.startsWith(temporarySchoolCodePrefix)) {
      return Strings.errSchoolCodeTemporary;
    }
    if (reservedSchoolCodes.contains(value)) {
      return Strings.errSchoolCodeReserved;
    }
    return null;
  }
}
