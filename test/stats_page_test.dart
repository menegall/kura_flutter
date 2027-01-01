import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kura_flutter/core/app_navigation.dart';
import 'package:kura_flutter/core/utils.dart';
import 'package:kura_flutter/features/home/pages/main_shell.dart';
import 'package:kura_flutter/features/home/pages/stats_page.dart';
import 'package:kura_flutter/features/home/widgets/app_tour.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String _b64(Object o) => base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');

class _FakeStorage extends LocalStorage {
  final _exp = DateTime.now().add(const Duration(days: 1)).millisecondsSinceEpoch ~/ 1000;
  @override
  Future<void> initialize() async {}
  @override
  Future<bool> hasAccessToken() async => true;
  @override
  Future<String?> accessToken() async => jsonEncode({
    'access_token': '${_b64({'alg': 'HS256', 'typ': 'JWT'})}.${_b64({'sub': 'u1', 'exp': _exp})}.eA',
    'token_type': 'bearer',
    'refresh_token': 'r',
    'expires_in': 86400,
    'expires_at': _exp,
    'user': {
      'id': 'u1',
      'aud': 'authenticated',
      'app_metadata': <String, dynamic>{},
      'user_metadata': <String, dynamic>{},
      'created_at': '2026-01-01T00:00:00Z',
    },
  });
  @override
  Future<void> removePersistedSession() async {}
  @override
  Future<void> persistSession(String persistSessionString) async {}
}

class _NoPkceStorage extends GotrueAsyncStorage {
  @override
  Future<String?> getItem({required String key}) async => null;
  @override
  Future<void> removeItem({required String key}) async {}
  @override
  Future<void> setItem({required String key, required String value}) async {}
}

String _iso(DateTime d) => d.toIso8601String().substring(0, 10);

void main() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final monthStart = DateTime(now.year, now.month);

  Map<String, dynamic> activity(String id, DateTime date) => {
    'id': id,
    'pupil_id': 'p1',
    'activity_date': _iso(date),
    'type': 'call',
    'duration': 1,
    'description': 'nota $id',
    'created_at': '2026-01-01T00:00:00Z',
  };

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Supabase.initialize(
      url: 'http://localhost',
      publishableKey: 'k',
      httpClient: MockClient((request) async {
        final Object body = request.url.path.endsWith('/pupils')
            ? [
                {
                  'id': 'p1',
                  'user_id': 'u1',
                  'name': 'Mario Rossi',
                  'max_hours': 10,
                  'tarif': 50,
                  'km_tarif': 1,
                  'created_at': '2026-01-01T00:00:00Z',
                  'activities': <dynamic>[],
                },
              ]
            : [
                activity('dentro', today),
                activity('fuori', DateTime(now.year, now.month, 0)),
              ];
        return http.Response(
          jsonEncode(body),
          200,
          request: request,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }),
      authOptions: FlutterAuthClientOptions(
        localStorage: _FakeStorage(),
        pkceAsyncStorage: _NoPkceStorage(),
        autoRefreshToken: false,
        detectSessionInUri: false,
      ),
    );
  });

  testWidgets('Periodo filtra dal/al e il caricamento del PDF si chiude da solo', (tester) async {
    tester.view.physicalSize = const Size(1400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pdfResponse = Completer<http.Response>();
    Map<String, dynamic>? sent;
    final pdfClient = MockClient((request) {
      sent = jsonDecode(request.body) as Map<String, dynamic>;
      return pdfResponse.future;
    });

    await http.runWithClient(() async {
      // Come in MainShell: la pagina vive in un navigatore annidato.
      await tester.pumpWidget(
        MaterialApp(
          home: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => const StatsPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Periodo'));
      await tester.pumpAndSettle();

      expect(find.text(formatDate(monthStart)), findsWidgets);
      expect(find.text('nota dentro'), findsOneWidget);
      expect(find.text('nota fuori'), findsNothing);

      await tester.ensureVisible(find.text('Esporta PDF'));
      await tester.tap(find.text('Esporta PDF'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Generazione PDF in corso...'), findsOneWidget);
      expect(sent, {
        'pupil_id': 'p1',
        'period_type': 'Periodo',
        'date_from': _iso(monthStart),
        'date_to': _iso(today),
      });

      pdfResponse.complete(http.Response('errore', 500));
      await tester.pumpAndSettle();
      expect(find.text('Generazione PDF in corso...'), findsNothing);
      expect(find.byType(StatsPage), findsOneWidget);
    }, () => pdfClient);
  });

  testWidgets('il tutorial evidenzia periodo e pulsanti nella pagina Statistiche', (tester) async {
    tester.view.physicalSize = const Size(1400, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(home: MainShell(tabRoots: [Text('home'), StatsPage(), Text('impostazioni')])),
    );
    await tester.pumpAndSettle();
    var finished = 0;
    startAppTour(tester.element(find.byType(MainShell)), onFinished: () => finished++);
    await tester.pumpAndSettle();

    Future<void> next(String button) async {
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
    }

    await next('Inizia'); // i passi dei pupilli mancano: si va a Statistiche
    expect(find.text('4 di 8'), findsOneWidget);
    expect(currentAppTab.value, AppTab.pupils);

    for (final (title, key) in [
      ('Scegli il periodo', TourKeys.statsPeriod),
      ('Esporta in PDF', TourKeys.exportPdf),
      ('Esporta in CSV', TourKeys.exportCsv),
    ]) {
      await next('Avanti');
      expect(find.text(title), findsOneWidget);
      expect(currentAppTab.value, AppTab.stats);
      final hole = (tester
              .widgetList<CustomPaint>(find.byType(CustomPaint))
              .map((w) => w.painter)
              .singleWhere((p) => p.runtimeType.toString() == '_HolePainter') as dynamic)
          .hole as Rect?;
      final target = tester.getRect(find.byKey(key));
      expect(hole!.contains(target.center), isTrue, reason: title);
      // L'elemento è portato in vista anche se la pagina va fatta scorrere.
      expect((Offset.zero & const Size(1400, 700)).contains(target.center), isTrue, reason: title);
    }
    expect(find.text('Statistiche (esempio)'), findsOneWidget);

    await next('Avanti');
    expect(find.text('8 di 8'), findsOneWidget);
    await next('Fine');
    expect(finished, 1);
    expect(currentAppTab.value, AppTab.pupils);
    expect(find.text('Statistiche (esempio)', skipOffstage: false), findsNothing);
  });

  testWidgets('saltando il tutorial da Statistiche si torna ai Pupilli', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(home: MainShell(tabRoots: [Text('home'), StatsPage(), Text('impostazioni')])),
    );
    await tester.pumpAndSettle();
    startAppTour(tester.element(find.byType(MainShell)), onFinished: () {});
    await tester.pumpAndSettle();
    await tester.tap(find.text('Inizia'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Avanti'));
    await tester.pumpAndSettle();
    expect(statsTourDemo.value, isTrue);
    await tester.tap(find.text('Salta'));
    await tester.pumpAndSettle();
    expect(statsTourDemo.value, isFalse);
    expect(currentAppTab.value, AppTab.pupils);
  });
}
