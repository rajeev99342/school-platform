import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:school_platform/core/network/api_client_provider.dart';

import '../support/fake_http_adapter.dart';
import '../support/test_container.dart';

void main() {
  test('no token, code or Authorization header in logs during sign-in, '
      'refresh and API calls', () async {
    final List<String> captured = <String>[];
    final DebugPrintCallback originalDebugPrint = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) =>
        captured.add(message ?? '');
    final Level originalLevel = Logger.root.level;
    Logger.root.level = Level.ALL;
    final StreamSubscription<LogRecord> logs = Logger.root.onRecord.listen(
      (LogRecord r) => captured.add('${r.message} ${r.error ?? ''}'),
    );
    addTearDown(() {
      debugPrint = originalDebugPrint;
      Logger.root.level = originalLevel;
      logs.cancel();
    });

    late TestHarness harness;
    await runZoned(
      () async {
        int calls = 0;
        harness = TestHarness(
          adapter: FakeHttpAdapter(
            <CannedResponse>[],
            handler: (RequestOptions r) async => ++calls == 2
                ? CannedResponse(401, problemJson(401, 'UNAUTHENTICATED'))
                : CannedResponse(200, currentUserJson()),
          ),
        );
        final ProviderContainer c = harness.container();
        await signInNow(c);
        await c.read(schoolApiClientProvider).dio.get<dynamic>('/me');
        // 401 -> refresh -> retry.
        await c.read(schoolApiClientProvider).dio.get<dynamic>('/me');
        harness.clock.advance(const Duration(hours: 1));
        await c.read(schoolApiClientProvider).dio.get<dynamic>('/me');
      },
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, String line) => captured.add(line),
      ),
    );

    expect(harness.oidc.refreshCalls, greaterThanOrEqualTo(1));
    final String all = captured.join('\n');
    for (final String secret in harness.oidc.issuedSecrets) {
      expect(all, isNot(contains(secret)));
    }
    expect(all.toLowerCase(), isNot(contains('authorization')));
    expect(all.toLowerCase(), isNot(contains('bearer')));
    expect(all, isNot(contains('code=')));
  });

  group('static scan of lib/', () {
    final List<File> dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((File f) => f.path.endsWith('.dart'))
        .toList();

    String read(File f) => f.readAsStringSync();

    test('no LogInterceptor (and never with requestHeader: true)', () {
      for (final File f in dartFiles) {
        final String source = read(f);
        expect(source, isNot(contains('LogInterceptor(')), reason: f.path);
        expect(
          source,
          isNot(contains(RegExp(r'requestHeader\s*:\s*true'))),
          reason: f.path,
        );
      }
    });

    test('no shared_preferences in core/auth or core/network (nor anywhere '
        'in lib)', () {
      for (final File f in dartFiles) {
        expect(
          read(f),
          isNot(contains('package:shared_preferences')),
          reason: f.path,
        );
      }
      final String pubspec = File('pubspec.yaml').readAsStringSync();
      expect(pubspec, isNot(contains('shared_preferences')));
      expect(pubspec, isNot(contains('oidc_default_store')));
    });

    test('no print/debugPrint in core/auth, core/network or core/storage', () {
      for (final File f in dartFiles.where(
        (File f) => RegExp(r'core[/\\](auth|network|storage)').hasMatch(f.path),
      )) {
        expect(
          read(f),
          isNot(contains(RegExp(r'\b(print|debugPrint)\('))),
          reason: f.path,
        );
      }
    });

    test('no WebView, password field or client secret', () {
      for (final File f in dartFiles) {
        final String source = read(f);
        expect(source, isNot(contains('webview')), reason: f.path);
        expect(source, isNot(contains('obscureText')), reason: f.path);
        expect(source, isNot(contains('clientSecret')), reason: f.path);
      }
    });

    test('offline_access is requested only by the phone scope list', () {
      for (final File f in dartFiles) {
        if (read(f).contains("'offline_access'")) {
          expect(f.path, endsWith('oidc_library_client.dart'));
        }
      }
    });

    test('web/index.html: no-referrer, no inline or third-party scripts', () {
      final String html = File('web/index.html').readAsStringSync();
      expect(html, contains('<meta name="referrer" content="no-referrer">'));
      final Iterable<RegExpMatch> scripts = RegExp(
        r'<script([^>]*)>([\s\S]*?)</script>',
      ).allMatches(html);
      for (final RegExpMatch s in scripts) {
        expect(s.group(2)!.trim(), isEmpty, reason: 'inline script');
        expect(s.group(1), contains('src="flutter_bootstrap.js"'));
      }
    });
  });
}
