import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/models/player_rank.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Rank emblem: generated neon artwork per rank, with icon fallback.
class RankEmblem extends StatelessWidget {
  const RankEmblem({super.key, required this.rank, this.size = 64, this.locked = false});

  final PlayerRank rank;
  final double size;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final emblem = ClipOval(
      child: Image.asset(
        'assets/images/ranks/rank_${rank.index}.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: rank.color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(color: rank.color, width: 2),
          ),
          child: Icon(rank.icon, color: rank.color, size: size * 0.45),
        ),
      ),
    );
    final decorated = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: locked ? null : [BoxShadow(color: rank.color.withValues(alpha: 0.35), blurRadius: size * 0.35)],
      ),
      child: emblem,
    );
    if (!locked) return decorated;
    return Opacity(
      opacity: 0.35,
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix([
          0.33, 0.33, 0.33, 0, 0, //
          0.33, 0.33, 0.33, 0, 0,
          0.33, 0.33, 0.33, 0, 0,
          0, 0, 0, 1, 0,
        ]),
        child: decorated,
      ),
    );
  }
}

class RankCard extends StatelessWidget {
  const RankCard({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.watch<GamificationRepository>();
    final rank = g.currentRank;
    final next = PlayerRank.getNextRank(rank.index);

    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color.alphaBlend(rank.color.withValues(alpha: 0.10), AppColors.richBlack), AppColors.richBlack],
      ),
      borderColor: rank.color.withValues(alpha: 0.35),
      child: Column(
        children: [
          Row(
            children: [
              RankEmblem(rank: rank, size: 68),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.rankCaps, style: AppText.overline.copyWith(color: rank.color)),
                    const SizedBox(height: 4),
                    Text(context.l10n.rankName(rank), style: AppText.title.copyWith(fontSize: 22)),
                    const SizedBox(height: 4),
                    Text(context.l10n.pointsCount(g.totalPoints),
                        style: AppText.caption.copyWith(fontFeatures: AppText.tabular)),
                  ],
                ),
              ),
              _DayStreak(days: g.dailyStreak),
            ],
          ),
          const SizedBox(height: 18),
          ProgressBar(value: g.progressToNextRank, color: rank.color),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  next == null
                      ? context.l10n.topRank
                      : context.l10n.ptsToNext(g.pointsToNextRank, context.l10n.rankName(next)),
                  style: AppText.caption,
                ),
              ),
              if (next != null) Icon(next.icon, size: 16, color: AppColors.faintGrey),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayStreak extends StatelessWidget {
  const _DayStreak({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final on = days > 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: (on ? AppColors.crimsonRed : AppColors.gunmetal).withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(Icons.local_fire_department_rounded, color: on ? AppColors.crimsonRed : AppColors.faintGrey, size: 22),
          const SizedBox(height: 2),
          Text('$days', style: AppText.number(17, color: on ? AppColors.pureWhite : AppColors.mutedGrey)),
          Text(context.l10n.dayCaps(days), style: AppText.overline.copyWith(fontSize: 9)),
        ],
      ),
    );
  }
}
