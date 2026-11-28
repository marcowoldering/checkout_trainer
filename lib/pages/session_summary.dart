import 'dart:math' as math;

import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/pages/trainer.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';

class SessionSummaryPage extends StatelessWidget {
  const SessionSummaryPage({super.key, required this.args});

  final SessionSummaryArgs args;

  List<AttemptResult> get _results => args.results;

  int get _correct => _results.where((r) => r.correct).length;

  double get _accuracy => _results.isEmpty ? 0 : _correct / _results.length;

  int get _points => _results.fold(0, (s, r) => s + r.points);

  double get _avgTimeMs {
    final correct = _results.where((r) => r.correct).toList();
    if (correct.isEmpty) return 0;
    return correct.fold<int>(0, (s, r) => s + r.timeMs) / correct.length;
  }

  String _headline(BuildContext context) {
    if (_results.isEmpty) return context.l10n.summaryEmpty;
    if (_accuracy == 1) return context.l10n.summaryPerfect;
    if (_accuracy >= 0.8) return context.l10n.summarySharp;
    if (_accuracy >= 0.5) return context.l10n.summarySolid;
    return context.l10n.summaryKeepAtIt;
  }

  @override
  Widget build(BuildContext context) {
    final misses = _results.where((r) => !r.correct).toList();
    final color = _accuracy >= 0.8
        ? AppColors.emeraldGreen
        : _accuracy >= 0.5
            ? AppColors.amberGold
            : AppColors.crimsonRed;

    return Scaffold(
      body: SafeArea(
        child: MaxWidth(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    Text(context.l10n.modeTitle(args.mode).toUpperCase(),
                        style: AppText.overline, textAlign: TextAlign.center),
                    const SizedBox(height: 6),
                    Text(_headline(context), style: AppText.largeTitle, textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    Center(
                        child:
                            _AccuracyRing(value: _accuracy, color: color, correct: _correct, total: _results.length)),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: StatTile(
                            value: '+$_points',
                            label: context.l10n.points,
                            icon: Icons.stars_rounded,
                            color: AppColors.amberGold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: StatTile(
                            value: formatSeconds(_avgTimeMs),
                            label: context.l10n.avgFinish,
                            icon: Icons.timer_outlined,
                            color: AppColors.skyBlue,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: StatTile(
                            value: '${args.bestStreak}',
                            label: context.l10n.bestStreak,
                            icon: Icons.local_fire_department_rounded,
                            color: AppColors.crimsonRed,
                          ),
                        ),
                      ],
                    ),
                    if (misses.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      SectionLabel(context.l10n.learnThese(misses.length)),
                      SurfaceCard(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        child: Column(
                          children: [
                            for (var i = 0; i < misses.length; i++) ...[
                              if (i > 0) const Divider(),
                              _MissRow(result: misses[i]),
                            ],
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 28),
                    SectionLabel(context.l10n.allCheckouts),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [for (final r in _results) _ScoreBubble(result: r)],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(label: context.l10n.done, onPressed: () => Navigator.of(context).pop()),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: PrimaryButton(
                        label: context.l10n.playAgain,
                        icon: Icons.replay_rounded,
                        onPressed: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (_) => TrainerPage(mode: args.mode)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccuracyRing extends StatelessWidget {
  const _AccuracyRing({required this.value, required this.color, required this.correct, required this.total});

  final double value;
  final Color color;
  final int correct;
  final int total;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) {
        return SizedBox(
          width: 190,
          height: 190,
          child: CustomPaint(
            painter: _ArcPainter(value: v, color: color),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${(v * 100).round()}%', style: AppText.number(48)),
                  const SizedBox(height: 6),
                  Text(context.l10n.correctOfTotal(correct, total), style: AppText.caption),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ArcPainter extends CustomPainter {
  _ArcPainter({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - stroke;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = AppColors.gunmetal,
    );
    if (value <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * value,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke + 8
          ..strokeCap = StrokeCap.round
          ..color = color.withValues(alpha: 0.25)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10));
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * value, false, paint);
  }

  @override
  bool shouldRepaint(_ArcPainter old) => old.value != value || old.color != color;
}

class _MissRow extends StatelessWidget {
  const _MissRow({required this.result});

  final AttemptResult result;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          SizedBox(width: 58, child: Text('${result.score}', style: AppText.number(26))),
          Expanded(child: DartRoute(result.route, size: 14)),
          Text(context.l10n.resultTitle(result.kind), style: AppText.caption.copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}

class _ScoreBubble extends StatelessWidget {
  const _ScoreBubble({required this.result});

  final AttemptResult result;

  @override
  Widget build(BuildContext context) {
    final color = result.correct ? AppColors.emeraldGreen : AppColors.crimsonRed;
    return Container(
      width: 58,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          Text('${result.score}', style: AppText.number(17)),
          const SizedBox(height: 4),
          Icon(result.correct ? Icons.check_rounded : Icons.close_rounded, size: 14, color: color),
        ],
      ),
    );
  }
}
