import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/app/school_platform_app.dart';

void main() {
  testWidgets('shows the School Platform starter screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: SchoolPlatformApp()));
    await tester.pumpAndSettle();
    expect(find.text('School Platform'), findsOneWidget);
  });
}
