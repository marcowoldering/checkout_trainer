import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/helpers/checkout_rules.dart';
import 'package:checout_trainer/helpers/darts_checkouts.dart';
import 'package:checout_trainer/repositories/custom_checkout_repository.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/dart_keypad.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum _Filter { all, twoDart, threeDart, weak, custom }

extension on _Filter {
  String label(AppLocalizations l) => switch (this) {
        _Filter.all => l.filterAll,
        _Filter.twoDart => l.filterTwoDart,
        _Filter.threeDart => l.filterThreeDart,
        _Filter.weak => l.filterWeak,
        _Filter.custom => l.filterCustom,
      };
}

class CheckoutsPage extends StatefulWidget {
  const CheckoutsPage({super.key});

  @override
  State<CheckoutsPage> createState() => _CheckoutsPageState();
}

class _CheckoutsPageState extends State<CheckoutsPage> {
  final _search = TextEditingController();
  _Filter _filter = _Filter.all;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<CustomCheckoutRepository>();
    final stats = context.watch<StatisticsRepository>();
    final all = repo.allRoutes;
    final weak = stats.weakScores().toSet();
    final q = _search.text.trim();

    final scores = all.keys.where((s) {
      if (q.isNotEmpty && !s.toString().startsWith(q)) return false;
      final route = all[s]!;
      return switch (_filter) {
        _Filter.all => true,
        _Filter.twoDart => route.length <= 2,
        _Filter.threeDart => route.length == 3,
        _Filter.weak => weak.contains(s),
        _Filter.custom => repo.isCustom(s),
      };
    }).toList()
      ..sort((a, b) => b.compareTo(a));

    return SafeArea(
      bottom: false,
      child: MaxWidth(
        child: Column(
          children: [
            LargeTitleHeader(title: context.l10n.tabCheckouts, subtitle: context.l10n.finishesCount(all.length)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _search,
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
                style: AppText.headline,
                decoration: InputDecoration(
                  hintText: context.l10n.searchScore,
                  hintStyle: AppText.body.copyWith(color: AppColors.mutedGrey),
                  prefixIcon: const Icon(Icons.search_rounded, color: AppColors.mutedGrey),
                  suffixIcon: q.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.cancel_rounded, color: AppColors.mutedGrey, size: 20),
                          onPressed: () => setState(_search.clear),
                        ),
                  filled: true,
                  fillColor: AppColors.charcoal,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                ),
              ),
            ),
            SizedBox(
              height: 56,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                children: [
                  for (final f in _Filter.values) ...[
                    _FilterChip(
                      label: f.label(context.l10n),
                      selected: f == _filter,
                      onTap: () => setState(() => _filter = f),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            Expanded(
              child: scores.isEmpty
                  ? _EmptyState(filter: _filter)
                  : ListView.separated(
                      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: scores.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final s = scores[i];
                        return _CheckoutRow(
                          score: s,
                          route: all[s]!,
                          isCustom: repo.isCustom(s),
                          mastery: stats.getCheckoutStats(s)?.masteryLevel ?? 'New',
                          onTap: () => showCheckoutDetail(context, s),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.pureWhite : AppColors.charcoal,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.pureWhite : AppColors.gunmetal),
        ),
        child: Text(
          label,
          style: AppText.caption.copyWith(
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.deepBlack : AppColors.softWhite,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.filter});

  final _Filter filter;

  @override
  Widget build(BuildContext context) {
    final text = switch (filter) {
      _Filter.weak => context.l10n.emptyWeak,
      _Filter.custom => context.l10n.emptyCustom,
      _ => context.l10n.emptySearch,
    };
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(text, style: AppText.body, textAlign: TextAlign.center),
      ),
    );
  }
}

class _CheckoutRow extends StatelessWidget {
  const _CheckoutRow({
    required this.score,
    required this.route,
    required this.isCustom,
    required this.mastery,
    required this.onTap,
  });

  final int score;
  final List<String> route;
  final bool isCustom;
  final String mastery;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      radius: 18,
      borderColor: isCustom ? AppColors.amberGold.withValues(alpha: 0.45) : null,
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: AppColors.forMastery(mastery), shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          SizedBox(width: 56, child: Text('$score', style: AppText.number(24))),
          Expanded(child: DartRoute(route, size: 13)),
          if (isCustom) ...[
            Text(context.l10n.customCaps, style: AppText.overline.copyWith(fontSize: 9, color: AppColors.amberGold)),
            const SizedBox(width: 6),
          ],
          const Icon(Icons.chevron_right_rounded, color: AppColors.faintGrey),
        ],
      ),
    );
  }
}

// ======================================================================
// Detail & editor sheets

Future<void> showCheckoutDetail(BuildContext context, int score) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => _CheckoutDetailSheet(score: score),
  );
}

class _CheckoutDetailSheet extends StatelessWidget {
  const _CheckoutDetailSheet({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<CustomCheckoutRepository>();
    final stats = context.watch<StatisticsRepository>().getCheckoutStats(score);
    final route = repo.routeFor(score) ?? const [];
    final isCustom = repo.isCustom(score);
    final mastery = stats?.masteryLevel ?? 'New';

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('$score', style: AppText.number(64)),
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    context.l10n.mastery(mastery).toUpperCase(),
                    style: AppText.overline.copyWith(
                      color: mastery == 'New' ? AppColors.skyBlue : AppColors.forMastery(mastery),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(isCustom ? context.l10n.yourRoute : context.l10n.proRoute, style: AppText.overline),
            const SizedBox(height: 10),
            DartRoute(route, size: 22),
            if (isCustom) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(context.l10n.defaultPrefix, style: AppText.caption),
                  DartRoute(DartCheckouts.checkouts[score] ?? const [], size: 11, dimmed: true),
                ],
              ),
            ],
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(child: _MiniStat(label: context.l10n.attempts, value: '${stats?.attempts ?? 0}')),
                Expanded(
                  child: _MiniStat(
                    label: context.l10n.success,
                    value: stats == null || stats.attempts == 0 ? '–' : '${(stats.successRate * 100).round()}%',
                  ),
                ),
                Expanded(
                    child: _MiniStat(label: context.l10n.avgTime, value: formatSeconds(stats?.averageTimeMs ?? 0))),
              ],
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: context.l10n.changeRoute,
              icon: Icons.edit_rounded,
              color: AppColors.charcoal,
              onPressed: () async {
                final newRoute = await showModalBottomSheet<List<String>>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => RouteEditorSheet(score: score, initial: route),
                );
                if (newRoute == null) return;
                final def = DartCheckouts.checkouts[score];
                if (def != null && CheckoutRules.sameRoute(def, newRoute)) {
                  await repo.removeCheckout(score);
                } else {
                  await repo.addCheckout(score, newRoute);
                }
              },
            ),
            if (isCustom) ...[
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () => repo.removeCheckout(score),
                  child: Text(context.l10n.resetToDefault, style: AppText.body.copyWith(color: AppColors.amberGold)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppText.number(22)),
        const SizedBox(height: 4),
        Text(label, style: AppText.caption),
      ],
    );
  }
}

class RouteEditorSheet extends StatefulWidget {
  const RouteEditorSheet({super.key, required this.score, required this.initial});

  final int score;
  final List<String> initial;

  @override
  State<RouteEditorSheet> createState() => _RouteEditorSheetState();
}

class _RouteEditorSheetState extends State<RouteEditorSheet> {
  final List<String> _darts = [];
  DartModifier _modifier = DartModifier.treble;

  bool get _valid => CheckoutRules.isValidCheckout(widget.score, _darts);

  ThrowState get _state => _darts.isEmpty ? ThrowState.inProgress : CheckoutRules.evaluate(widget.score, _darts);

  void _add(String d) {
    if (_darts.length >= 3 || _state != ThrowState.inProgress) return;
    setState(() {
      _darts.add(d);
      final r = widget.score - CheckoutRules.total(_darts);
      if (r >= 2 && r <= 40 && r.isEven) _modifier = DartModifier.double;
    });
  }

  @override
  Widget build(BuildContext context) {
    final haptics = context.read<SettingsRepository>().hapticEnabled;
    final remaining = widget.score - CheckoutRules.total(_darts);
    final state = _state;
    final String status;
    final Color statusColor;
    if (_valid) {
      status = context.l10n.validCheckout;
      statusColor = AppColors.emeraldGreen;
    } else if (state == ThrowState.bust) {
      status = remaining == 0 ? context.l10n.mustFinishDouble : context.l10n.bustUndo;
      statusColor = AppColors.crimsonRed;
    } else {
      status = _darts.isEmpty ? context.l10n.enterDarts : context.l10n.nLeft(remaining);
      statusColor = AppColors.mutedGrey;
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  Expanded(child: Text(context.l10n.routeFor(widget.score), style: AppText.title)),
                  Text(status, style: AppText.caption.copyWith(color: statusColor, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 54,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.charcoal,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: i < _darts.length
                              ? AppColors.forDart(_darts[i]).withValues(alpha: 0.7)
                              : AppColors.gunmetal,
                        ),
                      ),
                      child: Text(
                        i < _darts.length ? (_darts[i] == 'Bull' ? 'BULL' : _darts[i]) : '–',
                        style: AppText.number(20, color: i < _darts.length ? AppColors.pureWhite : AppColors.faintGrey),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),
            DartKeypad(
              modifier: _modifier,
              keyHeight: 44,
              haptics: haptics,
              enabled: _darts.length < 3 && state == ThrowState.inProgress,
              canUndo: _darts.isNotEmpty,
              onModifierChanged: (m) => setState(() => _modifier = m),
              onDart: _add,
              onUndo: () => setState(() => _darts.removeLast()),
            ),
            const SizedBox(height: 14),
            PrimaryButton(
              label: context.l10n.saveRoute,
              color: AppColors.emeraldGreen,
              foreground: AppColors.deepBlack,
              onPressed: _valid ? () => Navigator.of(context).pop(List<String>.of(_darts)) : null,
            ),
          ],
        ),
      ),
    );
  }
}
