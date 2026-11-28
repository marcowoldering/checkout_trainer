import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/main.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/pages/session_summary.dart';
import 'package:checout_trainer/pages/settings.dart';
import 'package:checout_trainer/pages/trainer.dart';
import 'package:checout_trainer/repositories/custom_checkout_repository.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const sizes = {
  'iPhone SE': Size(375, 667),
  'iPhone 17': Size(402, 874),
  'iPad': Size(1024, 1366),
};

Future<Widget> app(Widget home, Locale locale) async {
  SharedPreferences.setMockInitialValues({'settings_timer_duration': 0});
  final repos = (
    CustomCheckoutRepository(),
    SettingsRepository(),
    StatisticsRepository(),
    GamificationRepository(),
  );
  await repos.$1.initCheckouts();
  await repos.$2.init();
  await repos.$3.init();
  await repos.$4.init();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: repos.$1),
      ChangeNotifierProvider.value(value: repos.$2),
      ChangeNotifierProvider.value(value: repos.$3),
      ChangeNotifierProvider.value(value: repos.$4),
    ],
    child: MaterialApp(
      theme: AppTheme.darkTheme,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

Future<void> loadFonts() async {
  final loader = FontLoader('Chivo');
  for (final f in Directory('assets/fonts/Chivo/static').listSync().whereType<File>()) {
    if (f.path.endsWith('.ttf')) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
  }
  await loader.load();
}

void main() {
  setUpAll(loadFonts);
  for (final locale in AppLocalizations.supportedLocales) {
    for (final entry in sizes.entries) {
      group('${locale.languageCode} ${entry.key}', () {
        final l = lookupAppLocalizations(locale);
        Future<void> render(WidgetTester tester, Widget home) async {
          tester.view.physicalSize = entry.value * 3;
          tester.view.devicePixelRatio = 3;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(await app(home, locale));
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);
        }

        testWidgets('main shell tabs', (tester) async {
          await render(tester, const MainShell());
          for (final tab in [l.tabCheckouts, l.tabProgress, l.tabTrain]) {
            await tester.tap(find.text(tab).last);
            await tester.pump(const Duration(milliseconds: 500));
            expect(tester.takeException(), isNull, reason: tab);
          }
        });

        testWidgets('trainer and result panel', (tester) async {
          await render(tester, const TrainerPage(mode: TrainingMode.quick));
          await tester.tap(find.bySemanticsLabel(l.showAnswer));
          await tester.pump(const Duration(milliseconds: 600));
          expect(tester.takeException(), isNull);
          expect(find.text(l.nextCheckout), findsOneWidget);
        });

        testWidgets('settings', (tester) async {
          await render(tester, const SettingsPage());
        });

        testWidgets('summary', (tester) async {
          await render(
            tester,
            SessionSummaryPage(
              args: SessionSummaryArgs(
                mode: TrainingMode.quick,
                bestStreak: 3,
                results: [
                  for (var i = 0; i < 10; i++)
                    AttemptResult(
                      score: 100 + i,
                      darts: const ['T20', 'D20'],
                      route: const ['T20', 'D20'],
                      kind: i.isEven ? ResultKind.checkout : ResultKind.bust,
                      timeMs: 4000,
                      points: i.isEven ? 15 : 0,
                    ),
                ],
              ),
            ),
          );
        });
      });
    }
  }
}
