import 'dart:math' as math;

import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/models/daily_stats.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/pages/trainer.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/rank_card.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.onOpenProgress});

  final VoidCallback? onOpenProgress;

  void _start(BuildContext context, TrainingMode mode) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => TrainerPage(mode: mode)));
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsRepository>();
    final stats = context.watch<StatisticsRepository>();
    final weakCount = stats.weakScores().length;
    final timerText = settings.timerEnabled ? context.l10n.timerEach(settings.timerDuration) : context.l10n.noTimer;

    return SafeArea(
      bottom: false,
      child: MaxWidth(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 0, 18),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset('assets/icon/checkout_trainer_logo_small.png', width: 38, height: 38),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CHECKOUT', style: AppText.headline.copyWith(letterSpacing: 2.5, height: 1)),
                        Text(
                          'TRAINER',
                          style: AppText.overline.copyWith(color: AppColors.amberGold, letterSpacing: 5.5, height: 1.3),
                        ),
                      ],
                    ),
                  ),
                  CircleIconButton(
                    icon: Icons.tune_rounded,
                    tooltip: context.l10n.settings,
                    onTap: () => Navigator.of(context).pushNamed('/settings'),
                  ),
                ],
              ),
            ),
            RankCard(onTap: onOpenProgress),
            const SizedBox(height: 12),
            _DailyGoalCard(today: stats.today, goal: settings.dailyGoal, week: stats.getRecentDays(days: 7)),
            const SizedBox(height: 28),
            SectionLabel(context.l10n.tabTrain),
            _QuickRoundCard(
              subtitle: context.l10n.quickRoundSubtitle(settings.roundLength, timerText),
              onTap: () => _start(context, TrainingMode.quick),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ModeTile(
                    mode: TrainingMode.weakSpots,
                    color: AppColors.amberGold,
                    subtitle: weakCount == 0 ? context.l10n.weakSpotsEmpty : context.l10n.weakSpotsCount(weakCount),
                    onTap: () => _start(context, TrainingMode.weakSpots),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ModeTile(
                    mode: TrainingMode.endless,
                    color: AppColors.emeraldGreen,
                    subtitle: context.l10n.endlessSubtitle,
                    onTap: () => _start(context, TrainingMode.endless),
                  ),
                ),
              ],
            ),
            if (showDonationLink) ...[
              const SizedBox(height: 36),
              Center(
                child: Pressable(
                  onTap: () => launchUrl(
                    Uri.parse('https://buymeacoffee.com/marcowoldering'),
                    mode: LaunchMode.externalApplication,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.coffee_rounded, color: AppColors.amberGold, size: 16),
                        const SizedBox(width: 8),
                        Text(context.l10n.coffeeFooter, style: AppText.caption),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({required this.today, required this.goal, required this.week});

  final DailyStats today;
  final int goal;
  final List<DailyStats> week;

  @override
  Widget build(BuildContext context) {
    final progress = (today.correct / goal).clamp(0.0, 1.0);
    final done = today.correct >= goal;

    return SurfaceCard(
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progress),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => CustomPaint(
                painter: _MiniRing(value: v, color: done ? AppColors.emeraldGreen : AppColors.amberGold),
                child: Center(
                  child: done
                      ? const Icon(Icons.check_rounded, color: AppColors.emeraldGreen, size: 28)
                      : Text('${(v * 100).round()}%', style: AppText.number(14, weight: FontWeight.w800)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(done ? context.l10n.dailyGoalDone : context.l10n.dailyGoal, style: AppText.headline),
                const SizedBox(height: 3),
                Text(
                  context.l10n.dailyGoalProgress(today.correct, goal),
                  style: AppText.caption.copyWith(fontFeatures: AppText.tabular),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final d in week)
                      _WeekDot(
                        letter: context.l10n.weekdayInitial(DateTime.parse(d.date).weekday),
                        fill: (d.correct / goal).clamp(0.0, 1.0),
                        isToday: d.date == today.date,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekDot extends StatelessWidget {
  const _WeekDot({required this.letter, required this.fill, required this.isToday});

  final String letter;
  final double fill;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final color = fill >= 1 ? AppColors.emeraldGreen : AppColors.amberGold;
    return Column(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fill > 0 ? color.withValues(alpha: 0.2 + 0.8 * fill) : AppColors.charcoal,
            border: Border.all(color: isToday ? AppColors.pureWhite : Colors.transparent, width: 1.5),
          ),
          child: fill >= 1 ? const Icon(Icons.check_rounded, size: 13, color: AppColors.deepBlack) : null,
        ),
        const SizedBox(height: 4),
        Text(letter, style: AppText.overline.copyWith(fontSize: 9, color: isToday ? AppColors.pureWhite : null)),
      ],
    );
  }
}

class _MiniRing extends CustomPainter {
  _MiniRing({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 6.0;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - stroke / 2;
    canvas.drawCircle(
        c,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = AppColors.gunmetal);
    if (value <= 0) return;
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_MiniRing old) => old.value != value || old.color != color;
}

class _QuickRoundCard extends StatelessWidget {
  const _QuickRoundCard({required this.subtitle, required this.onTap});

  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: context.l10n.startQuickRound,
      child: Container(
        constraints: const BoxConstraints(minHeight: 132),
        decoration: BoxDecoration(
          gradient: AppColors.crimsonGradient,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(color: AppColors.crimsonRed.withValues(alpha: 0.35), blurRadius: 28, offset: const Offset(0, 10)),
          ],
        ),
        child: Stack(
          children: [
            Positioned(right: -30, top: -30, child: _Rings(color: Colors.white.withValues(alpha: 0.12))),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(context.l10n.quickRoundOverline, style: AppText.overline.copyWith(color: Colors.white70)),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(context.l10n.startTraining, style: AppText.largeTitle.copyWith(fontSize: 28)),
                        ),
                        const SizedBox(height: 6),
                        Text(subtitle, style: AppText.body.copyWith(color: Colors.white.withValues(alpha: 0.85))),
                      ],
                    ),
                  ),
                  Container(
                    width: 58,
                    height: 58,
                    decoration: const BoxDecoration(color: AppColors.pureWhite, shape: BoxShape.circle),
                    child: const Icon(Icons.play_arrow_rounded, color: AppColors.crimsonRed, size: 34),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Rings extends StatelessWidget {
  const _Rings({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (final s in [190.0, 136.0, 82.0, 30.0])
            Container(
              width: s,
              height: s,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 2)),
            ),
        ],
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({required this.mode, required this.color, required this.subtitle, required this.onTap});

  final TrainingMode mode;
  final Color color;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
            child: Icon(mode.icon, color: color, size: 22),
          ),
          const SizedBox(height: 16),
          Text(context.l10n.modeTitle(mode), style: AppText.headline),
          const SizedBox(height: 2),
          Text(subtitle, style: AppText.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
