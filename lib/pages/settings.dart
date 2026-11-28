import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<SettingsRepository>();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: MaxWidth(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                child: Row(
                  children: [
                    CircleIconButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      tooltip: context.l10n.back,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 24),
                child: Text(context.l10n.settings, style: AppText.largeTitle),
              ),
              SectionLabel(context.l10n.training),
              _Group(children: [
                _Block(
                  title: context.l10n.timerPerCheckout,
                  child: Segmented<int>(
                    options: {
                      for (final t in SettingsRepository.timerOptions)
                        t: t == 0 ? context.l10n.off : context.l10n.secondsShort(t)
                    },
                    value: s.timerDuration,
                    onChanged: s.setTimerDuration,
                  ),
                ),
                _Block(
                  title: context.l10n.roundLength,
                  child: Segmented<int>(
                    options: {for (final n in SettingsRepository.roundLengthOptions) n: '$n'},
                    value: s.roundLength,
                    onChanged: s.setRoundLength,
                  ),
                ),
                _Block(
                  title: context.l10n.scoreRange,
                  trailing: Text('${s.minScore} – ${s.maxScore}',
                      style: AppText.headline.copyWith(color: AppColors.amberGold, fontFeatures: AppText.tabular)),
                  child: RangeSlider(
                    values: RangeValues(s.minScore.toDouble(), s.maxScore.toDouble()),
                    min: 2,
                    max: 170,
                    divisions: 168,
                    onChanged: (v) => s.setScoreRange(v.start.round(), v.end.round()),
                    onChangeEnd: (_) {
                      if (s.hapticEnabled) HapticFeedback.selectionClick();
                    },
                  ),
                ),
                _Block(
                  title: context.l10n.dartsNeeded,
                  child: Segmented<String>(
                    options: {
                      'all': context.l10n.dartsAll,
                      '2-dart': context.l10n.dartsOneTwo,
                      '3-dart': context.l10n.dartsThree
                    },
                    value: s.dartCountFilter,
                    onChanged: s.setDartCountFilter,
                  ),
                ),
                _SwitchRow(
                  title: context.l10n.strictMode,
                  subtitle: context.l10n.strictModeSub,
                  value: s.strictMode,
                  onChanged: s.setStrictMode,
                ),
              ]),
              const SizedBox(height: 28),
              SectionLabel(context.l10n.dailyGoal),
              _Group(children: [
                _Block(
                  title: context.l10n.checkoutsPerDay,
                  child: Segmented<int>(
                    options: {for (final g in SettingsRepository.dailyGoalOptions) g: '$g'},
                    value: s.dailyGoal,
                    onChanged: s.setDailyGoal,
                  ),
                ),
              ]),
              const SizedBox(height: 28),
              SectionLabel(context.l10n.feedback),
              _Group(children: [
                _SwitchRow(
                  title: context.l10n.haptics,
                  subtitle: context.l10n.hapticsSub,
                  value: s.hapticEnabled,
                  onChanged: s.setHapticEnabled,
                ),
              ]),
              if (showDonationLink) ...[
                const SizedBox(height: 28),
                SectionLabel(context.l10n.support),
                _Group(children: [
                  _LinkRow(
                    icon: Icons.coffee_rounded,
                    iconColor: AppColors.amberGold,
                    title: context.l10n.buyCoffee,
                    subtitle: context.l10n.buyCoffeeSub,
                    onTap: () => launchUrl(
                      Uri.parse('https://buymeacoffee.com/marcowoldering'),
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                ]),
              ],
              const SizedBox(height: 28),
              SectionLabel(context.l10n.data),
              _Group(children: [
                _LinkRow(
                  icon: Icons.delete_outline_rounded,
                  iconColor: AppColors.crimsonRed,
                  title: context.l10n.resetAll,
                  subtitle: context.l10n.resetAllSub,
                  destructive: true,
                  onTap: () => _confirmReset(context),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(context.l10n.resetConfirmTitle),
        content: const Text(
          'This permanently deletes your statistics, checkout history, points, streaks and achievements. Custom routes are kept.',
        ),
        actions: [
          CupertinoDialogAction(
              isDefaultAction: true, onPressed: () => Navigator.pop(ctx, false), child: Text(context.l10n.cancel)),
          CupertinoDialogAction(
              isDestructiveAction: true, onPressed: () => Navigator.pop(ctx, true), child: Text(context.l10n.reset)),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await context.read<StatisticsRepository>().resetStats();
    if (!context.mounted) return;
    await context.read<GamificationRepository>().resetProgress();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.resetDone)));
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(indent: 16, endIndent: 16),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: AppText.headline.copyWith(fontSize: 16))),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({required this.title, required this.subtitle, required this.value, required this.onChanged});

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.headline.copyWith(fontSize: 16)),
                const SizedBox(height: 3),
                Text(subtitle, style: AppText.caption),
              ],
            ),
          ),
          CupertinoSwitch(value: value, activeTrackColor: AppColors.emeraldGreen, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration:
                  BoxDecoration(color: iconColor.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(11)),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.headline.copyWith(fontSize: 16, color: destructive ? AppColors.crimsonRed : null),
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppText.caption),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.faintGrey),
          ],
        ),
      ),
    );
  }
}
