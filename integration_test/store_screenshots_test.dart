// Drives the app through the screens used for App Store screenshots.
// Run it through tool/store_screenshots.py, which captures the simulator screen
// (with status bar) whenever a STORE_SHOT marker is printed.
import 'dart:convert';
import 'dart:math';

import 'package:checout_trainer/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Realistic demo progress so the screenshots don't show an empty app.
Future<void> seedDemoData() async {
  final rng = Random(7);
  const bogey = {169, 168, 166, 165, 163, 162, 159};
  final history = <String, dynamic>{};
  for (var s = 2; s <= 170; s++) {
    if (bogey.contains(s)) continue;
    final pNew = s <= 60 ? 0.05 : (s <= 110 ? 0.2 : 0.45);
    if (rng.nextDouble() < pNew) continue;
    final attempts = 3 + rng.nextInt(12);
    final base = s <= 40 ? 0.95 : (s <= 80 ? 0.85 : (s <= 120 ? 0.7 : 0.55));
    final rate = (base + (rng.nextDouble() - 0.5) * 0.4).clamp(0.1, 1.0);
    history['$s'] = {
      'score': s,
      'attempts': attempts,
      'successes': (attempts * rate).round(),
      'totalTimeMs': attempts * (3500 + rng.nextInt(5500)),
    };
  }
  String day(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  final now = DateTime.now();
  final daily = <String, dynamic>{};
  for (var i = 0; i < 30; i++) {
    if (i >= 9 && rng.nextDouble() < 0.35) continue;
    final d = day(now.subtract(Duration(days: i)));
    final practiced = i == 0 ? 16 : 14 + rng.nextInt(25);
    final correct = (practiced * (0.6 + rng.nextDouble() * 0.3)).round();
    daily[d] = {
      'date': d,
      'practiced': practiced,
      'correct': i == 0 ? 10 : correct,
      'totalTimeMs': practiced * 6000,
      'pointsEarned': correct * 14,
    };
  }
  int sum(String k) => history.values.fold(0, (a, v) => a + (v[k] as int));
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  await prefs.setInt('stats_total_practiced', sum('attempts'));
  await prefs.setInt('stats_total_correct', sum('successes'));
  await prefs.setInt('stats_total_time_ms', sum('totalTimeMs'));
  await prefs.setInt('stats_current_streak', 6);
  await prefs.setInt('stats_best_streak', 23);
  await prefs.setString('stats_checkout_history', jsonEncode(history));
  await prefs.setString('stats_daily_history', jsonEncode(daily));
  await prefs.setInt('game_total_points', 3120);
  await prefs.setInt('game_daily_streak', 9);
  await prefs.setString('game_last_practice_date', day(now));
  await prefs.setString(
      'game_unlocked_achievements', jsonEncode(['first_checkout', 'streak_10', 'daily_7', 'speed_demon', 'century']));
  await prefs.setInt('settings_timer_duration', 30);
  // Fixed score so the trainer shots are reproducible: 121 = T20, 11, Bull.
  await prefs.setInt('settings_min_score', 121);
  await prefs.setInt('settings_max_score', 121);
}

Future<void> settle(WidgetTester tester, [int ms = 1200]) async {
  for (var t = 0; t < ms; t += 100) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> shot(WidgetTester tester, String name, {int hold = 2500}) async {
  // ignore: avoid_print
  print('STORE_SHOT:$name');
  await settle(tester, hold);
}

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).last);
  await settle(tester, 500);
}

Future<void> tapLabel(WidgetTester tester, String label) async {
  await tester.tap(find.bySemanticsLabel(RegExp('^${RegExp.escape(label)}')).last);
  await settle(tester, 500);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('store screenshots', (tester) async {
    final semantics = tester.ensureSemantics();
    await seedDemoData();
    app.main();
    await settle(tester, 4000);
    await shot(tester, '1_home');

    await tapText(tester, 'Start training');
    await settle(tester, 1200);
    await tapText(tester, 'TREBLE');
    await tapText(tester, '20');
    await tapText(tester, 'SINGLE');
    await tapText(tester, '11');
    await shot(tester, '2_trainer');
    await tester.tap(find.text('BULL').last);
    await settle(tester, 700);
    await shot(tester, '3_checkout', hold: 400);

    // End the session: one finished checkout leads to the round summary.
    await settle(tester, 1500);
    for (final overline in ['ACHIEVEMENT UNLOCKED', 'RANK UP']) {
      final banner = find.text(overline);
      if (banner.evaluate().isNotEmpty) {
        await tester.tap(banner.first); // banners dismiss on tap
        await settle(tester, 800);
      }
    }
    await tester.tap(find.byIcon(Icons.close_rounded).first);
    await settle(tester, 1500);
    await shot(tester, '6_summary');
    await tapText(tester, 'Done');

    await tapText(tester, 'Checkouts');
    await shot(tester, '5_checkouts');

    await tapText(tester, 'Progress');
    await shot(tester, '4_progress');
    await tester.dragFrom(const Offset(200, 600), const Offset(0, -700));
    await settle(tester, 1200);
    await shot(tester, '7_mastery');
    semantics.dispose();
  });
}
