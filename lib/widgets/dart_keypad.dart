import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum DartModifier {
  single('S', 'Single', 1),
  double('D', 'Double', 2),
  treble('T', 'Treble', 3);

  const DartModifier(this.short, this.label, this.multiplier);
  final String short;
  final String label;
  final int multiplier;

  String get prefix => this == DartModifier.single ? '' : short;

  Color get color {
    switch (this) {
      case DartModifier.single:
        return AppColors.pureWhite;
      case DartModifier.double:
        return AppColors.crimsonRed;
      case DartModifier.treble:
        return AppColors.emeraldGreen;
    }
  }
}

/// Dartboard input: S/D/T modifier, numbers 1–20, outer bull, bull and undo.
class DartKeypad extends StatelessWidget {
  const DartKeypad({
    super.key,
    required this.modifier,
    required this.onModifierChanged,
    required this.onDart,
    required this.onUndo,
    this.enabled = true,
    this.canUndo = true,
    this.keyHeight = 52,
    this.haptics = true,
  });

  final DartModifier modifier;
  final ValueChanged<DartModifier> onModifierChanged;
  final ValueChanged<String> onDart;
  final VoidCallback onUndo;
  final bool enabled;
  final bool canUndo;
  final double keyHeight;
  final bool haptics;

  static const double gap = 7;

  void _tap(VoidCallback action) {
    if (haptics) HapticFeedback.lightImpact();
    action();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ModifierBar(
          value: modifier,
          height: keyHeight * 0.9,
          onChanged: (m) => _tap(() => onModifierChanged(m)),
        ),
        const SizedBox(height: gap + 3),
        for (var row = 0; row < 4; row++) ...[
          Row(
            children: [
              for (var col = 0; col < 5; col++) ...[
                if (col > 0) const SizedBox(width: gap),
                Expanded(child: _numberKey(context, row * 5 + col + 1)),
              ],
            ],
          ),
          const SizedBox(height: gap),
        ],
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _Key(
                height: keyHeight,
                enabled: enabled,
                onTap: () => _tap(() => onDart('25')),
                accent: AppColors.amberGold,
                child: _keyLabel('25', context.l10n.outerCaps),
              ),
            ),
            const SizedBox(width: gap),
            Expanded(
              flex: 2,
              child: _Key(
                height: keyHeight,
                enabled: enabled,
                onTap: () => _tap(() => onDart('Bull')),
                accent: AppColors.crimsonRed,
                strong: true,
                child: _keyLabel('BULL', '50'),
              ),
            ),
            const SizedBox(width: gap),
            Expanded(
              child: _Key(
                height: keyHeight,
                enabled: canUndo,
                onTap: () => _tap(onUndo),
                semanticLabel: context.l10n.undoLastDart,
                child: Icon(Icons.backspace_outlined,
                    size: 22, color: canUndo ? AppColors.pureWhite : AppColors.faintGrey),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _keyLabel(String main, String sub) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(main, style: AppText.number(17, color: enabled ? AppColors.pureWhite : AppColors.faintGrey)),
        const SizedBox(height: 3),
        Text(sub, style: AppText.overline.copyWith(fontSize: 9, letterSpacing: 1)),
      ],
    );
  }

  Widget _numberKey(BuildContext context, int n) {
    final isSingle = modifier == DartModifier.single;
    return _Key(
      height: keyHeight,
      enabled: enabled,
      accent: isSingle ? null : modifier.color,
      onTap: () => _tap(() => onDart('${modifier.prefix}$n')),
      semanticLabel: '${context.l10n.modifierLabel(modifier)} $n',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$n', style: AppText.number(20, color: enabled ? AppColors.pureWhite : AppColors.faintGrey)),
          if (!isSingle) ...[
            const SizedBox(height: 3),
            Text(
              '${n * modifier.multiplier}',
              style: AppText.number(10, color: modifier.color.withValues(alpha: 0.9), weight: FontWeight.w700),
            ),
          ],
        ],
      ),
    );
  }
}

class _ModifierBar extends StatelessWidget {
  const _ModifierBar({required this.value, required this.onChanged, required this.height});

  final DartModifier value;
  final ValueChanged<DartModifier> onChanged;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.deepBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gunmetal.withValues(alpha: 0.6)),
      ),
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth / 3;
        return Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              left: w * value.index,
              top: 0,
              bottom: 0,
              width: w,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                decoration: BoxDecoration(
                  color: value == DartModifier.single ? AppColors.gunmetal : value.color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: value == DartModifier.single
                      ? null
                      : [BoxShadow(color: value.color.withValues(alpha: 0.45), blurRadius: 14)],
                ),
              ),
            ),
            Row(
              children: [
                for (final m in DartModifier.values)
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(m),
                      child: Semantics(
                        button: true,
                        selected: m == value,
                        label: context.l10n.modifierLabel(m),
                        child: Center(
                          child: Text(
                            context.l10n.modifierLabel(m).toUpperCase(),
                            style: AppText.overline.copyWith(
                              fontSize: 13,
                              color: m == value
                                  ? (m == DartModifier.single ? AppColors.pureWhite : AppColors.deepBlack)
                                  : AppColors.mutedGrey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      }),
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({
    required this.child,
    required this.onTap,
    required this.height,
    this.enabled = true,
    this.accent,
    this.strong = false,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback onTap;
  final double height;
  final bool enabled;
  final Color? accent;
  final bool strong;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final a = accent;
    return Pressable(
      onTap: enabled ? onTap : null,
      haptic: false,
      scale: 0.92,
      semanticLabel: semanticLabel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: height,
        decoration: BoxDecoration(
          color: a == null
              ? AppColors.charcoal
              : Color.alphaBlend(a.withValues(alpha: strong ? 0.16 : 0.10), AppColors.charcoal),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: a == null ? AppColors.gunmetal.withValues(alpha: 0.8) : a.withValues(alpha: strong ? 0.6 : 0.35),
          ),
        ),
        alignment: Alignment.center,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          opacity: enabled ? 1 : 0.4,
          child: child,
        ),
      ),
    );
  }
}
