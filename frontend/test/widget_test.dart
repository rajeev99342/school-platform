import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_platform/app/school_platform_app.dart';
import 'package:school_platform/core/network/api_client_provider.dart';

void main() {
  testWidgets('shows the School Platform starter screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          apiBaseUrlProvider.overrideWithValue(
            'https://api.example.invalid/api/v1',
          ),
        ],
        child: const SchoolPlatformApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('School Platform'), findsOneWidget);
    expect(find.text('https://api.example.invalid/api/v1'), findsOneWidget);
  });
}
