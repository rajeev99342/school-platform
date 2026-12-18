import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The current calendar year (upper bound of `establishedYear`). Tests
/// override it.
final Provider<int> currentYearProvider = Provider<int>(
  (Ref ref) => DateTime.now().year,
);
