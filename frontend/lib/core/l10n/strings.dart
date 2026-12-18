/// User-facing English strings (pilot language, owner decision). Kept in
/// one place so the app can be localized without touching widgets.
abstract final class Strings {
  static const String appName = 'School Platform';

  // Sign-in
  static const String signIn = 'Sign in';
  static const String signOut = 'Sign out';
  static const String signInIntro =
      'Sign in with your school account. You will continue in your browser.';
  static const String signedOutBanner = 'You have signed out.';
  static const String expiredBanner =
      'Your session has ended. Please sign in again.';
  static const String failedBanner =
      'Sign-in could not be completed. Please try again.';
  static const String loading = 'Loading…';
  static const String tryAgain = 'Try again';

  // Account and access
  static const String accountBlockedTitle = "This account can't be used";
  static const String accountBlockedBody =
      'Please contact your school for help.';
  static const String noSchoolTitle = 'No school yet';

  /// Q-ONB-7 text (owner decision); names no schools.
  static const String noSchoolBody =
      "This number isn't registered with any school yet. Ask your class "
      'teacher for a join code.';
  static const String errorTitle = 'Something went wrong';
  static const String notAvailableTitle = 'Page not available';
  static const String notAvailableBody =
      "This page isn't available for your account.";
  static const String goHome = 'Go to home';

  // School and role
  static const String selectSchoolTitle = 'Choose a school';
  static const String switchSchool = 'Switch school';
  static const String switchRole = 'Switch role';
  static const String home = 'Home';
  static const String account = 'Account';
  static const String platformTitle = 'Platform administration';
  static const String homePlaceholder =
      'Your dashboard will appear here as features are added.';
  static const String signedInAs = 'Signed in';

  // School profile and campuses (M2-01)
  static const String school = 'School';
  static const String schoolProfileTitle = 'School profile';
  static const String schoolProfileEmpty = 'No school profile is available.';
  static const String edit = 'Edit';
  static const String editSchoolProfile = 'Edit school profile';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String reload = 'Reload';
  static const String notSet = 'Not set';
  static const String saved = 'Saved.';
  static const String campuses = 'Campuses';
  static const String campusesEmpty = 'No campus has been added yet.';
  static const String addCampus = 'Add campus';
  static const String editCampus = 'Edit campus';
  static const String makeDefault = 'Make default';
  static const String deactivate = 'Deactivate';
  static const String reactivate = 'Reactivate';
  static const String defaultBadge = 'Default';
  static const String statusActive = 'Active';
  static const String statusInactive = 'Inactive';
  static const String campusMoreActions = 'Campus actions';
  static const String makeDefaultOnCreate = 'Make this the default campus';
  static const String address = 'Address';

  // Platform schools (M2-01a)
  static const String schools = 'Schools';
  static const String schoolsEmpty =
      'No schools yet. Add the first school to get started.';
  static const String addSchool = 'Add school';
  static const String editSchool = 'Edit school';
  static const String schoolMoreActions = 'School actions';
  static const String suspend = 'Suspend';
  static const String statusSuspended = 'Suspended';
  static const String statusClosed = 'Closed';
  static const String offlineTitle = "You're offline";
  static const String previousPage = 'Previous page';
  static const String nextPage = 'Next page';
  static String pageOf(int page, int pages) => 'Page $page of $pages';
  static const String defaultCampus = 'Default campus';
  static const String noDefaultCampus =
      "This school has no default campus, so campus details can't be edited "
      'here.';
  static const String newSchoolNote =
      'The school gets a temporary code and a default campus named "Main '
      'campus" at this address.';
  static const String schoolAdded = 'School added.';
  static const String schoolSuspended = 'School suspended.';
  static const String schoolReactivated = 'School reactivated.';
  static String suspendSchoolTitle(String name) => 'Suspend $name?';
  static const String suspendSchoolBody =
      'Its members lose access to the school until it is reactivated. No '
      'data is deleted.';
  static String reactivateSchoolTitle(String name) => 'Reactivate $name?';
  static const String reactivateSchoolBody =
      'Its members can use the school again.';
  static const String fieldStatusReason = 'Reason (optional)';
  static const String statusReasonHint =
      'Kept in the audit log. Do not include names or phone numbers.';

  // Permanent school code (M2-01b, ADR-029)
  static const String setSchoolCode = 'Set school code';
  static const String codeTemporary = 'Temporary';
  static const String codePermanent = 'Permanent';
  static String codePermanentSince(DateTime at) =>
      'Permanent since ${formatDate(at)}';
  static const String schoolCodeFinalizerHint =
      'The Principal sets the permanent code.';
  static String currentSchoolCode(String code) => 'Current code: $code';
  static const String fieldNewSchoolCode = 'Permanent school code';
  static const String schoolCodeHelper =
      '4 to 20 capital letters, digits or hyphens, for example SPS-BLR.';
  static const String continueAction = 'Continue';
  static const String confirmSchoolCodeTitle = 'Set the permanent school code?';
  static String confirmSchoolCodeBody(String code) =>
      'Your school code will be $code. This is permanent. It cannot be '
      'changed later, by you or anyone else. Staff and parents will use it '
      'to find your school. Do not include student or staff names, phone '
      'numbers or other personal details.';
  static const String goBack = 'Go back';
  static const String setCodePermanently = 'Set code permanently';
  static const String schoolCodeSet = 'School code set.';
  static const String errSchoolCodeAlreadySet =
      'The school code has already been set.';
  static const String errSchoolCodeDetailsChanged =
      'The school details changed while you were saving. Check the code '
      'and confirm again.';
  static const String errSchoolCodeUsed =
      'This code is already used. Choose another.';
  static const String errSchoolCodeFormat =
      'Use 4 to 20 capital letters, digits or hyphens, starting and ending '
      'with a letter or digit.';
  static const String errSchoolCodeDoubleHyphen =
      "Don't use two hyphens in a row.";
  static const String errSchoolCodeLetter = 'Include at least one letter.';
  static const String errSchoolCodeTemporary =
      'Codes starting with TMP- are only for temporary codes.';
  static const String errSchoolCodeReserved =
      'This word is reserved. Choose another code.';

  static const List<String> _months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// A date such as "18 Dec 2026", in the device's time zone.
  static String formatDate(DateTime at) {
    final DateTime local = at.toLocal();
    return '${local.day} ${_months[local.month - 1]} ${local.year}';
  }

  // Field labels
  static const String fieldName = 'School name';
  static const String fieldShortName = 'Short name';
  static const String fieldBoard = 'Board';
  static const String fieldManagementType = 'Management type';
  static const String fieldAffiliationNumber = 'Affiliation number';
  static const String fieldUdiseCode = 'UDISE+ code';
  static const String fieldEstablishedYear = 'Established year';
  static const String fieldMedium = 'Medium of instruction';
  static const String fieldContactPhone = 'Contact phone';
  static const String fieldContactEmail = 'Contact email';
  static const String fieldWebsite = 'Website';
  static const String fieldTimezone = 'Time zone';
  static const String fieldSchoolCode = 'School code';
  static const String fieldCampusCode = 'Campus code';
  static const String fieldCampusName = 'Campus name';
  static const String fieldLine1 = 'Address line 1';
  static const String fieldLine2 = 'Address line 2';
  static const String fieldCity = 'City';
  static const String fieldDistrict = 'District';
  static const String fieldState = 'State or union territory';
  static const String fieldPinCode = 'PIN code';
  static const String fieldMapUrl = 'Map link';
  static const String phoneHint = '10-digit mobile or +country code';

  // Validation
  static const String errRequired = 'This field is required.';
  static const String errCannotClear = "This can't be cleared once set.";
  static const String errEdgeSpaces = 'Remove spaces at the start or end.';
  static const String errBlank = "This can't be only spaces.";
  static String errMaxLength(int max) => 'Use at most $max characters.';
  static const String errNameLength = 'Use 2 to 200 characters.';
  static const String errUdise = 'Enter the 11-digit UDISE+ code.';
  static String errYear(int max) => 'Enter a year from 1800 to $max.';
  static const String errPhone =
      'Enter a 10-digit mobile number or a number starting with +.';
  static const String errEmail = 'Enter a valid email address.';
  static const String errWebsite =
      'Enter a link starting with http:// or '
      'https://.';
  static const String errMapUrl = 'Enter a link starting with https://.';
  static const String errPinCode = 'Enter a 6-digit PIN code.';
  static const String errCampusCode =
      'Use 2 to 20 letters, digits or hyphens, starting with a letter or '
      'digit.';

  // API failures
  static const String errVersionConflict =
      'This was changed by someone else. Reload to see the latest.';
  static const String errDuplicateCode =
      'This code is already used in this school.';
  static const String errPermissionDenied =
      "You don't have permission to make this change.";
  static const String errNotFound =
      'This item no longer exists. Reload to see the latest.';
  static const String errValidation = 'Please correct the highlighted fields.';
  static const String errInvalidRequest =
      'The change could not be sent. Please try again.';
  static const String errStateConflict = "This change isn't allowed right now.";
  static const String errSchoolStateConflict =
      "A closed school's status can't be changed.";
  static const String errSchoolCodeTaken =
      'The school could not be added. Please try again.';

  // Campus state conflicts (chosen on the client; the server's `detail` is
  // never shown, ADR-022)
  static const String errCampusDefaultDeactivate =
      "The default campus can't be deactivated. Make another campus the "
      'default first.';
  static const String errCampusLastActive =
      'A school needs at least one active campus.';
  static const String errCampusInactiveDefault =
      'Reactivate this campus before making it the default.';
  static const String errCampusUnsetDefault =
      'Choose another campus as the default instead.';
  static const String errCampusStateConflict =
      "This change isn't allowed for this campus right now.";
  static const String errNetwork =
      "We couldn't reach the server. Check your connection and try again.";
  static const String errGeneric = 'Something went wrong. Please try again.';
  static const String errSchoolAccess =
      "You can't use this school right now. Choose another school.";

  static String boardLabel(String code) => switch (code) {
    'CBSE' => 'CBSE',
    'ICSE' => 'ICSE (CISCE)',
    'STATE_BOARD' => 'State board',
    'IB' => 'International Baccalaureate (IB)',
    'CAMBRIDGE' => 'Cambridge (CAIE)',
    'OTHER' => 'Other',
    _ => code,
  };

  static String managementTypeLabel(String code) => switch (code) {
    'PRIVATE_UNAIDED' => 'Private unaided',
    'PRIVATE_AIDED' => 'Private aided',
    'GOVERNMENT' => 'Government (state)',
    'LOCAL_BODY' => 'Local body',
    'CENTRAL_GOVERNMENT' => 'Central government',
    'OTHER' => 'Other',
    _ => code,
  };

  static String roleLabel(String code) => switch (code) {
    'SCHOOL_ADMIN' => 'School admin',
    'PRINCIPAL' => 'Principal',
    'TEACHER' => 'Teacher',
    'NON_TEACHING_STAFF' => 'Staff',
    'STUDENT' => 'Student',
    'PARENT' => 'Parent',
    _ => 'Member',
  };
}
