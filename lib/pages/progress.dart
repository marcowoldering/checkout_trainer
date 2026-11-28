import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/helpers/checkout_rules.dart';
import 'package:checout_trainer/models/achievement.dart';
import 'package:checout_trainer/models/daily_stats.dart';
import 'package:checout_trainer/models/player_rank.dart';
import 'package:checout_trainer/pages/checkouts.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/rank_card.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatisticsRepository>();
    final game = context.watch<GamificationRepository>();

    return SafeArea(
      bottom: false,
      child: MaxWidth(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 32),
          children: [
            LargeTitleHeader(
              title: context.l10n.tabProgress,
              trailing: CircleIconButton(
                icon: Icons.tune_rounded,
                tooltip: context.l10n.settings,
                onTap: () => Navigator.of(context).pushNamed('/settings'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const RankCard(),
                  const SizedBox(height: 10),
                  _RankLadder(current: game.currentRank.index),
                  const SizedBox(height: 12),
                  _TileRow(children: [
                    StatTile(
                      value: '${stats.totalPracticed}',
                      label: context.l10n.checkoutsThrown,
                      icon: Icons.adjust_rounded,
                      color: AppColors.skyBlue,
                    ),
                    StatTile(
                      value: stats.totalPracticed == 0 ? '–' : '${(stats.accuracy * 100).round()}%',
                      label: context.l10n.accuracy,
                      icon: Icons.gps_fixed_rounded,
                      color: AppColors.emeraldGreen,
                    ),
                  ]),
                  const SizedBox(height: 10),
                  _TileRow(children: [
                    StatTile(
                      value: formatSeconds(stats.averageTimeMs),
                      label: context.l10n.avgTime,
                      icon: Icons.timer_outlined,
                      color: AppColors.amberGold,
                    ),
                    StatTile(
                      value: '${stats.bestStreak}',
                      label: context.l10n.bestStreak,
                      icon: Icons.local_fire_department_rounded,
                      color: AppColors.crimsonRed,
                    ),
                  ]),
                  const SizedBox(height: 28),
                  SectionLabel(
                    context.l10n.activity,
                    trailing: SizedBox(
                      width: 120,
                      child: Segmented<int>(
                        options: const {7: '7d', 30: '30d'},
                        value: _days,
                        onChanged: (v) => setState(() => _days = v),
                      ),
                    ),
                  ),
                  SurfaceCard(
                    padding: const EdgeInsets.fromLTRB(8, 20, 16, 12),
                    child: SizedBox(height: 180, child: _ActivityChart(days: stats.getRecentDays(days: _days))),
                  ),
                  const SizedBox(height: 28),
                  SectionLabel(
                    context.l10n.masteryMap,
                    trailing: Text(
                      context.l10n.masteredCount(stats.masteredCount),
                      style: AppText.caption.copyWith(color: AppColors.emeraldGreen),
                    ),
                  ),
                  const _MasteryMap(),
                  const SizedBox(height: 28),
                  SectionLabel(
                    context.l10n.achievements,
                    trailing: Text(
                      '${game.unlockedAchievements.length} / ${Achievement.all.length}',
                      style: AppText.caption.copyWith(color: AppColors.amberGold, fontFeatures: AppText.tabular),
                    ),
                  ),
                  _AchievementGrid(unlocked: game.unlockedAchievements),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankLadder extends StatelessWidget {
  const _RankLadder({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final r in PlayerRank.ranks)
            Expanded(
              child: Column(
                children: [
                  RankEmblem(rank: r, size: 46, locked: r.index > current),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: WordSafeText(
                      context.l10n.rankName(r),
                      style: AppText.caption.copyWith(
                        fontSize: 10,
                        height: 1.2,
                        fontWeight: r.index == current ? FontWeight.w800 : FontWeight.w500,
                        color: r.index == current
                            ? r.color
                            : (r.index < current ? AppColors.softWhite : AppColors.faintGrey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${r.minPoints}',
                    style: AppText.caption
                        .copyWith(fontSize: 9, color: AppColors.faintGrey, fontFeatures: AppText.tabular),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TileRow extends StatelessWidget {
  const _TileRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(child: children[i]),
          ],
        ],
      ),
    );
  }
}

class _ActivityChart extends StatelessWidget {
  const _ActivityChart({required this.days});

  final List<DailyStats> days;

  @override
  Widget build(BuildContext context) {
    if (days.every((d) => d.practiced == 0)) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bar_chart_rounded, color: AppColors.faintGrey, size: 40),
            const SizedBox(height: 10),
            Text(context.l10n.noDartsYet, style: AppText.headline),
            const SizedBox(height: 4),
            Text(context.l10n.activityEmpty, style: AppText.caption),
          ],
        ),
      );
    }
    final maxY = days.map((d) => d.practiced).reduce((a, b) => a > b ? a : b).toDouble();
    final wide = days.length <= 7;
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return BarChart(
      BarChartData(
        maxY: maxY * 1.15,
        alignment: BarChartAlignment.spaceAround,
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: (maxY / 3).clamp(1, double.infinity).ceilToDouble(),
          getDrawingHorizontalLine: (_) => const FlLine(color: AppColors.gunmetal, strokeWidth: 1, dashArray: [4, 4]),
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: AppColors.charcoal,
            tooltipRoundedRadius: 10,
            getTooltipItem: (group, _, __, ___) {
              final d = days[group.x];
              return BarTooltipItem(
                '${d.correct}/${d.practiced}',
                AppText.caption.copyWith(color: AppColors.pureWhite, fontWeight: FontWeight.w700),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: (maxY / 3).clamp(1, double.infinity).ceilToDouble(),
              getTitlesWidget: (v, meta) => v == meta.max
                  ? const SizedBox.shrink()
                  : Text(v.toInt().toString(), style: AppText.caption.copyWith(fontSize: 10)),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= days.length) return const SizedBox.shrink();
                if (!wide && i % 5 != 4) return const SizedBox.shrink();
                final date = DateTime.parse(days[i].date);
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    wide ? letters[date.weekday - 1] : '${date.day}/${date.month}',
                    style: AppText.caption.copyWith(fontSize: 10),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: [
          for (var i = 0; i < days.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: days[i].practiced.toDouble(),
                  width: wide ? 22 : 7,
                  borderRadius: BorderRadius.circular(wide ? 6 : 3),
                  rodStackItems: [
                    BarChartRodStackItem(0, days[i].correct.toDouble(), AppColors.emeraldGreen),
                    BarChartRodStackItem(days[i].correct.toDouble(), days[i].practiced.toDouble(),
                        AppColors.crimsonRed.withValues(alpha: 0.8)),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MasteryMap extends StatelessWidget {
  const _MasteryMap();

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatisticsRepository>();
    const columns = 13;
    final scores = [for (var s = 170; s >= 2; s--) s];

    return SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          LayoutBuilder(builder: (context, c) {
            const gap = 4.0;
            final cell = (c.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final s in scores)
                  _MapCell(
                    score: s,
                    size: cell,
                    possible: CheckoutRules.isCheckoutPossible(s),
                    level: stats.getCheckoutStats(s)?.masteryLevel ?? 'New',
                  ),
              ],
            );
          }),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final l in ['New', 'Struggling', 'Learning', 'Mastered'])
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: l == 'New' ? AppColors.charcoal : AppColors.forMastery(l),
                        borderRadius: BorderRadius.circular(3),
                        border: l == 'New' ? Border.all(color: AppColors.gunmetal) : null,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(context.l10n.mastery(l), style: AppText.caption.copyWith(fontSize: 11)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapCell extends StatelessWidget {
  const _MapCell({required this.score, required this.size, required this.possible, required this.level});

  final int score;
  final double size;
  final bool possible;
  final String level;

  @override
  Widget build(BuildContext context) {
    if (!possible) {
      return SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Container(
              width: 3, height: 3, decoration: const BoxDecoration(color: AppColors.gunmetal, shape: BoxShape.circle)),
        ),
      );
    }
    final isNew = level == 'New';
    final color = AppColors.forMastery(level);
    return Pressable(
      onTap: () => showCheckoutDetail(context, score),
      scale: 0.85,
      semanticLabel: '$score, ${context.l10n.mastery(level)}',
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isNew ? AppColors.charcoal : color.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(size * 0.25),
        ),
        child: size > 22
            ? Text(
                '$score',
                style: AppText.number(size * 0.34,
                    color: isNew ? AppColors.mutedGrey : AppColors.deepBlack, weight: FontWeight.w800),
              )
            : null,
      ),
    );
  }
}

class _AchievementGrid extends StatelessWidget {
  const _AchievementGrid({required this.unlocked});

  final Set<String> unlocked;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.9,
      children: [
        for (final a in Achievement.all) _AchievementTile(achievement: a, unlocked: unlocked.contains(a.id)),
      ],
    );
  }
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({required this.achievement, required this.unlocked});

  final Achievement achievement;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final color = unlocked ? achievement.color : AppColors.faintGrey;
    return SurfaceCard(
      padding: const EdgeInsets.all(10),
      radius: 18,
      borderColor: unlocked ? achievement.color.withValues(alpha: 0.45) : null,
      onTap: () => showModalBottomSheet(
        context: context,
        builder: (_) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 2),
                  ),
                  child: Icon(unlocked ? achievement.icon : Icons.lock_rounded, color: color, size: 34),
                ),
                const SizedBox(height: 16),
                Text(context.l10n.achievementName(achievement), style: AppText.title),
                const SizedBox(height: 6),
                Text(context.l10n.achievementDescription(achievement),
                    style: AppText.body, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                Text(
                  unlocked ? context.l10n.unlockedCaps : context.l10n.lockedCaps,
                  style: AppText.overline.copyWith(color: unlocked ? AppColors.emeraldGreen : AppColors.mutedGrey),
                ),
              ],
            ),
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withValues(alpha: unlocked ? 0.16 : 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(unlocked ? achievement.icon : Icons.lock_outline_rounded, color: color, size: 24),
          ),
          const SizedBox(height: 10),
          WordSafeText(
            context.l10n.achievementName(achievement),
            style: AppText.caption.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: unlocked ? AppColors.pureWhite : AppColors.mutedGrey,
            ),
          ),
        ],
      ),
    );
  }
}
