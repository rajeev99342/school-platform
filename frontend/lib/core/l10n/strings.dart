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
  static const String platformBody =
      'Platform tools will appear here. No school data is shown.';
  static const String homePlaceholder =
      'Your dashboard will appear here as features are added.';
  static const String signedInAs = 'Signed in';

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
