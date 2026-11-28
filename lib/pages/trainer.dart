import 'dart:async';
import 'dart:math' as math;

import 'package:checout_trainer/l10n/l10n.dart';
import 'package:checout_trainer/helpers/checkout_rules.dart';
import 'package:checout_trainer/models/achievement.dart';
import 'package:checout_trainer/models/player_rank.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/pages/session_summary.dart';
import 'package:checout_trainer/repositories/custom_checkout_repository.dart';
import 'package:checout_trainer/repositories/gamification_repository.dart';
import 'package:checout_trainer/repositories/settings_repository.dart';
import 'package:checout_trainer/repositories/statistics_repository.dart';
import 'package:checout_trainer/theme/app_theme.dart';
import 'package:checout_trainer/widgets/dart_keypad.dart';
import 'package:checout_trainer/widgets/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class TrainerPage extends StatefulWidget {
  const TrainerPage({super.key, this.mode = TrainingMode.quick});

  final TrainingMode mode;

  @override
  State<TrainerPage> createState() => _TrainerPageState();
}

class _TrainerPageState extends State<TrainerPage> with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _clock;
  final Stopwatch _watch = Stopwatch();
  final math.Random _rng = math.Random();
  Timer? _advanceTimer;
  Timer? _bannerTimer;

  CustomCheckoutRepository get _routes => context.read<CustomCheckoutRepository>();
  SettingsRepository get _settings => context.read<SettingsRepository>();
  StatisticsRepository get _statistics => context.read<StatisticsRepository>();
  GamificationRepository get _gamification => context.read<GamificationRepository>();

  int _score = 0;
  List<String> _route = const [];
  final List<String> _darts = [];
  DartModifier _modifier = DartModifier.single;
  bool _autoDouble = false;
  bool _resolving = false;
  AttemptResult? _result;
  final List<AttemptResult> _results = [];
  final List<int> _weakQueue = [];
  int _sessionStreak = 0;
  int _bestSessionStreak = 0;
  int _lastTickSecond = -1;
  _BannerData? _banner;

  bool get _timerEnabled => _settings.timerEnabled;
  int get _roundLength => _settings.roundLength;
  bool get _isLastOfRound => widget.mode.hasFixedLength && _results.length >= _roundLength;

  @override
  void initState() {
    super.initState();
    _clock = AnimationController(vsync: this, duration: _settings.timerDurationValue)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed && _result == null && !_resolving) {
          _resolve(ResultKind.timeout);
        }
      })
      ..addListener(_onTick);
    WidgetsBinding.instance.addObserver(this);
    if (widget.mode == TrainingMode.weakSpots) {
      final weak = _statistics.weakScores().where(_inPool).take(_roundLength).toList()..shuffle(_rng);
      _weakQueue.addAll(weak);
    }
    _startAttempt();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _advanceTimer?.cancel();
    _bannerTimer?.cancel();
    _clock.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_result == null && !_resolving) {
        _watch.start();
        if (_timerEnabled) _clock.forward();
      }
    } else {
      _clock.stop();
      _watch.stop();
    }
  }

  void _onTick() {
    if (!_timerEnabled || _result != null) return;
    final left = _secondsLeft;
    if (left != _lastTickSecond) {
      _lastTickSecond = left;
      if (left <= 5 && left > 0 && _settings.hapticEnabled) HapticFeedback.selectionClick();
    }
  }

  int get _secondsLeft => ((1 - _clock.value) * _settings.timerDurationValue.inMilliseconds / 1000).ceil();

  // ---------------------------------------------------------------- picking

  bool _inPool(int score) {
    final route = _routes.routeFor(score);
    if (route == null) return false;
    if (score < _settings.minScore || score > _settings.maxScore) return false;
    final f = _settings.dartCountFilter;
    if (f == '2-dart' && route.length != 2) return false;
    if (f == '3-dart' && route.length != 3) return false;
    return true;
  }

  int _pickScore() {
    if (widget.mode == TrainingMode.weakSpots && _weakQueue.isNotEmpty) {
      return _weakQueue.removeAt(0);
    }
    var pool = _routes.allRoutes.keys.where(_inPool).toList();
    if (pool.isEmpty) pool = _routes.allRoutes.keys.toList();
    if (pool.length > 1) pool.remove(_score);

    final weights = pool.map(_statistics.getCheckoutWeight).toList();
    final total = weights.fold<double>(0, (a, b) => a + b);
    var r = _rng.nextDouble() * total;
    for (var i = 0; i < pool.length; i++) {
      r -= weights[i];
      if (r <= 0) return pool[i];
    }
    return pool.last;
  }

  void _startAttempt() {
    _advanceTimer?.cancel();
    final score = _pickScore();
    setState(() {
      _score = score;
      _route = _routes.routeFor(score) ?? const [];
      _darts.clear();
      _result = null;
      _resolving = false;
      _applyAutoModifier(reset: true);
    });
    _lastTickSecond = -1;
    _watch
      ..reset()
      ..start();
    _clock.duration = _settings.timerDurationValue;
    _clock.reset();
    if (_timerEnabled) _clock.forward();
  }

  int get _remaining => _score - CheckoutRules.total(_darts);

  /// Pre-selects Double when the remaining score is a one-dart finish.
  void _applyAutoModifier({bool reset = false}) {
    final r = _remaining;
    final finishable = r >= 2 && r <= 40 && r.isEven;
    if (finishable) {
      _modifier = DartModifier.double;
      _autoDouble = true;
    } else if (_autoDouble || reset) {
      _modifier = DartModifier.single;
      _autoDouble = false;
    }
  }

  // ---------------------------------------------------------------- input

  void _onDart(String dart) {
    if (_result != null || _resolving || _darts.length >= CheckoutRules.maxDarts) return;
    setState(() => _darts.add(dart));
    final state = CheckoutRules.evaluate(_score, _darts);
    switch (state) {
      case ThrowState.finished:
        final onRoute = CheckoutRules.sameRoute(_darts, _route);
        _resolve(_settings.strictMode && !onRoute ? ResultKind.offRoute : ResultKind.checkout);
      case ThrowState.bust:
        _resolve(ResultKind.bust);
      case ThrowState.inProgress:
        setState(_applyAutoModifier);
    }
  }

  void _onUndo() {
    if (_result != null || _resolving || _darts.isEmpty) return;
    setState(() {
      _darts.removeLast();
      _applyAutoModifier();
    });
  }

  Future<void> _resolve(ResultKind kind) async {
    if (_resolving || _result != null) return;
    _resolving = true;
    _clock.stop();
    _watch.stop();
    final timeMs = _watch.elapsedMilliseconds;
    final totalMs = _settings.timerDurationValue.inMilliseconds;

    if (_settings.hapticEnabled) {
      kind.isCorrect ? HapticFeedback.heavyImpact() : HapticFeedback.vibrate();
    }

    var points = 0;
    final rankBefore = _gamification.currentRank;
    if (kind.isCorrect) {
      points = await _gamification.awardPoints(
        score: _score,
        remainingTimeMs: _timerEnabled ? (totalMs - timeMs).clamp(0, totalMs) : 0,
        maxTimeMs: _timerEnabled ? totalMs : 1,
      );
    }
    await _statistics.recordAttempt(score: _score, correct: kind.isCorrect, timeMs: timeMs, pointsEarned: points);

    if (kind.isCorrect) {
      await _gamification.checkAchievements(
        totalCorrect: _statistics.totalCorrect,
        totalPracticed: _statistics.totalPracticed,
        currentStreak: _statistics.currentStreak,
        timeMs: timeMs,
        score: _score,
        checkoutHistory: _statistics.checkoutHistory,
      );
    }
    if (!mounted) return;

    final result = AttemptResult(
      score: _score,
      darts: List.of(_darts),
      route: _route,
      kind: kind,
      timeMs: timeMs,
      points: points,
    );

    setState(() {
      _results.add(result);
      _result = result;
      _resolving = false;
      if (kind.isCorrect) {
        _sessionStreak++;
        _bestSessionStreak = math.max(_bestSessionStreak, _sessionStreak);
      } else {
        _sessionStreak = 0;
      }
    });

    final rankAfter = _gamification.currentRank;
    final unlocked = _gamification.popPendingAchievements();
    if (rankAfter.index > rankBefore.index) {
      _showBanner(_BannerData.rank(context.l10n, rankAfter));
    } else if (unlocked.isNotEmpty) {
      _showBanner(_BannerData.achievement(context.l10n, unlocked.first));
    }

    if (kind.isCorrect && !_isLastOfRound) {
      _advanceTimer = Timer(const Duration(milliseconds: 1600), () {
        if (mounted) _next();
      });
    }
  }

  void _showBanner(_BannerData data) {
    _bannerTimer?.cancel();
    setState(() => _banner = data);
    _bannerTimer = Timer(const Duration(milliseconds: 3200), () {
      if (mounted) setState(() => _banner = null);
    });
  }

  void _next() {
    _advanceTimer?.cancel();
    if (_isLastOfRound) {
      _finish();
    } else {
      _startAttempt();
    }
  }

  void _finish() {
    _advanceTimer?.cancel();
    _clock.stop();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => SessionSummaryPage(
          args: SessionSummaryArgs(mode: widget.mode, results: List.of(_results), bestStreak: _bestSessionStreak),
        ),
      ),
    );
  }

  void _close() {
    if (_results.isEmpty) {
      Navigator.of(context).pop();
    } else {
      _finish();
    }
  }

  // ---------------------------------------------------------------- UI

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final keyHeight = size.height < 700 ? 42.0 : (size.height < 800 ? 48.0 : 54.0);

    return PopScope(
      canPop: _results.isEmpty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        backgroundColor: AppColors.deepBlack,
        body: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Stack(
            children: [
              const _BackgroundGlow(),
              MaxWidth(
                maxWidth: 520,
                child: Column(
                  children: [
                    SafeArea(bottom: false, child: _buildHeader()),
                    Expanded(child: _buildRing()),
                    _buildSlots(),
                    const SizedBox(height: 14),
                    _buildBottomPanel(keyHeight),
                  ],
                ),
              ),
              _buildBanner(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          CircleIconButton(icon: Icons.close_rounded, tooltip: context.l10n.endSession, onTap: _close),
          Expanded(
            child: Column(
              children: [
                Text(context.l10n.modeTitle(widget.mode).toUpperCase(), style: AppText.overline),
                const SizedBox(height: 8),
                if (widget.mode.hasFixedLength)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: _RoundProgress(total: _roundLength, results: _results),
                  )
                else
                  _StreakPill(streak: _statistics.currentStreak),
              ],
            ),
          ),
          CircleIconButton(
            icon: Icons.lightbulb_outline_rounded,
            tooltip: context.l10n.showAnswer,
            onTap: _result == null && !_resolving ? () => _resolve(ResultKind.skipped) : null,
          ),
        ],
      ),
    );
  }

  Widget _buildRing() {
    final stats = _statistics.getCheckoutStats(_score);
    final mastery = stats?.masteryLevel ?? 'New';
    return LayoutBuilder(builder: (context, c) {
      final d = math.min(c.maxHeight - 16, 250.0).clamp(96.0, 250.0);
      return Center(
        child: AnimatedBuilder(
          animation: _clock,
          builder: (context, _) {
            final progress = _timerEnabled ? 1 - _clock.value : 1.0;
            final secondsLeft = _secondsLeft;
            final urgent = _timerEnabled && secondsLeft <= 5 && _result == null;
            final resultColor =
                _result == null ? null : (_result!.correct ? AppColors.emeraldGreen : AppColors.crimsonRed);
            final color = resultColor ?? (urgent ? AppColors.crimsonRed : AppColors.amberGold);
            return SizedBox(
              width: d,
              height: d,
              child: CustomPaint(
                painter: _RingPainter(progress: progress, color: color, stroke: math.max(5, d * 0.035)),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (d > 140)
                        Text(
                          !_timerEnabled
                              ? context.l10n.checkoutCaps
                              : (_result == null
                                  ? '${secondsLeft}s'
                                  : '${(_result!.timeMs / 1000).toStringAsFixed(1)}s'),
                          style: AppText.overline.copyWith(
                            color: urgent ? AppColors.crimsonRed : AppColors.mutedGrey,
                            fontFeatures: AppText.tabular,
                            fontSize: 13,
                          ),
                        ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, a) => FadeTransition(
                          opacity: a,
                          child: ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(a), child: child),
                        ),
                        child: Text(
                          '$_score',
                          key: ValueKey(_score),
                          style: AppText.number(d * 0.32, color: AppColors.pureWhite).copyWith(
                            shadows: [Shadow(color: color.withValues(alpha: 0.5), blurRadius: 24)],
                          ),
                        ),
                      ),
                      if (d > 120) ...[
                        SizedBox(height: d * 0.04),
                        _MasteryChip(level: mastery),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildSlots() {
    final state = CheckoutRules.evaluate(_score, _darts);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (var i = 0; i < CheckoutRules.maxDarts; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(
              child: _DartSlot(
                index: i,
                dart: i < _darts.length ? _darts[i] : null,
                remainingAfter: i < _darts.length ? _score - CheckoutRules.total(_darts.sublist(0, i + 1)) : null,
                active: _result == null && i == _darts.length,
                bust: state == ThrowState.bust && i == _darts.length - 1,
                finished: state == ThrowState.finished && i == _darts.length - 1,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomPanel(double keyHeight) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(14, 14, 14, math.max(bottomInset, 14) + 4),
      decoration: const BoxDecoration(
        color: AppColors.richBlack,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: AppColors.gunmetal)),
      ),
      child: Stack(
        children: [
          IgnorePointer(
            ignoring: _result != null,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: _result == null ? 1 : 0,
              child: DartKeypad(
                modifier: _modifier,
                keyHeight: keyHeight,
                haptics: _settings.hapticEnabled,
                enabled: !_resolving && _result == null,
                canUndo: _darts.isNotEmpty && _result == null,
                onModifierChanged: (m) => setState(() {
                  _modifier = m;
                  _autoDouble = false;
                }),
                onDart: _onDart,
                onUndo: _onUndo,
              ),
            ),
          ),
          if (_result != null)
            Positioned.fill(
              child: _ResultPanel(
                key: ValueKey(_results.length),
                result: _result!,
                isLast: _isLastOfRound,
                autoAdvance: _result!.correct && !_isLastOfRound,
                onNext: _next,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    final top = MediaQuery.paddingOf(context).top + 8;
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutBack,
      top: _banner == null ? -120 : top,
      left: 16,
      right: 16,
      child: _banner == null
          ? const SizedBox.shrink()
          : GestureDetector(
              onTap: () => setState(() => _banner = null),
              onVerticalDragEnd: (_) => setState(() => _banner = null),
              child: MaxWidth(maxWidth: 480, child: _AchievementBanner(data: _banner!)),
            ),
    );
  }
}

// ======================================================================
// Pieces

class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -160,
      left: -80,
      right: -80,
      child: IgnorePointer(
        child: Container(
          height: 520,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [AppColors.amberGold.withValues(alpha: 0.07), Colors.transparent],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.color, required this.stroke});

  final double progress;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - stroke) / 2 - 6;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(center, radius + stroke / 2 + 4, Paint()..color = AppColors.richBlack);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = AppColors.gunmetal.withValues(alpha: 0.6),
    );

    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);
    if (sweep <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke + 6
        ..strokeCap = StrokeCap.round
        ..color = color.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress || old.color != color || old.stroke != stroke;
}

class _MasteryChip extends StatelessWidget {
  const _MasteryChip({required this.level});

  final String level;

  @override
  Widget build(BuildContext context) {
    final color = level == 'New' ? AppColors.skyBlue : AppColors.forMastery(level);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child:
          Text(context.l10n.mastery(level).toUpperCase(), style: AppText.overline.copyWith(color: color, fontSize: 10)),
    );
  }
}

class _RoundProgress extends StatelessWidget {
  const _RoundProgress({required this.total, required this.results});

  final int total;
  final List<AttemptResult> results;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: i < results.length
                    ? (results[i].correct ? AppColors.emeraldGreen : AppColors.crimsonRed)
                    : (i == results.length ? AppColors.softWhite.withValues(alpha: 0.5) : AppColors.gunmetal),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final on = streak > 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.local_fire_department_rounded, size: 18, color: on ? AppColors.crimsonRed : AppColors.faintGrey),
        const SizedBox(width: 4),
        Text(context.l10n.inARow(streak),
            style: AppText.caption.copyWith(color: on ? AppColors.pureWhite : AppColors.mutedGrey)),
      ],
    );
  }
}

class _DartSlot extends StatelessWidget {
  const _DartSlot({
    required this.index,
    required this.dart,
    required this.remainingAfter,
    required this.active,
    required this.bust,
    required this.finished,
  });

  final int index;
  final String? dart;
  final int? remainingAfter;
  final bool active;
  final bool bust;
  final bool finished;

  @override
  Widget build(BuildContext context) {
    final filled = dart != null;
    final Color accent = bust
        ? AppColors.crimsonRed
        : finished
            ? AppColors.emeraldGreen
            : filled
                ? AppColors.forDart(dart!)
                : (active ? AppColors.softWhite : AppColors.gunmetal);

    String sub;
    if (!filled) {
      sub = context.l10n.dartN(index + 1);
    } else if (bust) {
      sub = context.l10n.bustCaps;
    } else if (finished) {
      sub = context.l10n.outCaps;
    } else {
      sub = context.l10n.leftCaps(remainingAfter ?? 0);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 66,
      decoration: BoxDecoration(
        color: filled ? accent.withValues(alpha: 0.10) : AppColors.richBlack,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: filled || active ? 0.75 : 0.6), width: active ? 1.5 : 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
            child: Text(
              filled ? (dart == 'Bull' ? 'BULL' : dart!) : '–',
              key: ValueKey(dart),
              style: AppText.number(22, color: filled ? AppColors.pureWhite : AppColors.faintGrey),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            sub,
            style: AppText.overline.copyWith(
              fontSize: 10,
              color: bust
                  ? AppColors.crimsonRed
                  : finished
                      ? AppColors.emeraldGreen
                      : AppColors.mutedGrey,
              fontFeatures: AppText.tabular,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultPanel extends StatefulWidget {
  const _ResultPanel({
    super.key,
    required this.result,
    required this.isLast,
    required this.autoAdvance,
    required this.onNext,
  });

  final AttemptResult result;
  final bool isLast;
  final bool autoAdvance;
  final VoidCallback onNext;

  @override
  State<_ResultPanel> createState() => _ResultPanelState();
}

class _ResultPanelState extends State<_ResultPanel> with SingleTickerProviderStateMixin {
  late final AnimationController _in = AnimationController(vsync: this, duration: const Duration(milliseconds: 380))
    ..forward();

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  String get _message {
    final r = widget.result;
    final onRoute = CheckoutRules.sameRoute(r.darts, r.route);
    switch (r.kind) {
      case ResultKind.checkout:
        return onRoute ? context.l10n.explainTextbook : context.l10n.explainValidOther;
      case ResultKind.offRoute:
        return context.l10n.explainStrict;
      case ResultKind.bust:
        final left = r.score - CheckoutRules.total(r.darts);
        final why = left == 1
            ? context.l10n.whyLeaveOne
            : left < 0
                ? context.l10n.whyOver
                : left == 0
                    ? context.l10n.whyDouble
                    : context.l10n.whyThreeDarts;
        return context.l10n.explainBust(why);
      case ResultKind.timeout:
        return context.l10n.explainTimeout;
      case ResultKind.skipped:
        return context.l10n.explainRevealed;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final color = r.correct ? AppColors.emeraldGreen : AppColors.crimsonRed;
    final icon = switch (r.kind) {
      ResultKind.checkout => Icons.check_rounded,
      ResultKind.timeout => Icons.timer_off_rounded,
      ResultKind.skipped => Icons.lightbulb_rounded,
      _ => Icons.close_rounded,
    };
    final showRoute = !(r.correct && CheckoutRules.sameRoute(r.darts, r.route));

    return FadeTransition(
      opacity: _in,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.06), end: Offset.zero)
            .animate(CurvedAnimation(parent: _in, curve: Curves.easeOutCubic)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ScaleTransition(
                            scale: CurvedAnimation(parent: _in, curve: Curves.elasticOut),
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(color: color, width: 2),
                                boxShadow: [BoxShadow(color: color.withValues(alpha: 0.35), blurRadius: 18)],
                              ),
                              child: Icon(icon, color: color, size: 28),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                              child: Text(context.l10n.resultTitle(r.kind),
                                  style: AppText.largeTitle.copyWith(fontSize: 26))),
                          if (r.points > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              decoration: BoxDecoration(
                                color: AppColors.amberGold.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.amberGold.withValues(alpha: 0.5)),
                              ),
                              child: Text('+${r.points}', style: AppText.number(17, color: AppColors.amberGold)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(_message, style: AppText.body),
                      const SizedBox(height: 12),
                      if (showRoute) DartRoute(r.route, size: 20),
                      if (r.darts.isNotEmpty && showRoute) ...[
                        const SizedBox(height: 18),
                        Text(context.l10n.yourDarts, style: AppText.overline.copyWith(fontSize: 11)),
                        const SizedBox(height: 8),
                        DartRoute(r.darts, size: 14, dimmed: true),
                      ],
                      if (!showRoute) DartRoute(r.darts, size: 20),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _NextButton(
                label: widget.isLast ? context.l10n.seeResults : context.l10n.nextCheckout,
                autoAdvance: widget.autoAdvance,
                onTap: widget.onNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  const _NextButton({required this.label, required this.autoAdvance, required this.onTap});

  final String label;
  final bool autoAdvance;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 56,
          color: AppColors.pureWhite,
          child: Stack(
            children: [
              if (autoAdvance)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 1600),
                  builder: (context, v, _) => FractionallySizedBox(
                    widthFactor: v,
                    child: Container(color: AppColors.emeraldGreen.withValues(alpha: 0.35)),
                  ),
                ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(label, style: AppText.headline.copyWith(color: AppColors.deepBlack)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, color: AppColors.deepBlack, size: 20),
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

class _BannerData {
  _BannerData({required this.overline, required this.title, required this.icon, required this.color});

  factory _BannerData.achievement(AppLocalizations l, Achievement a) =>
      _BannerData(overline: l.achievementUnlocked, title: l.achievementName(a), icon: a.icon, color: a.color);

  factory _BannerData.rank(AppLocalizations l, PlayerRank r) =>
      _BannerData(overline: l.rankUp, title: l.rankName(r), icon: r.icon, color: r.color);

  final String overline;
  final String title;
  final IconData icon;
  final Color color;
}

class _AchievementBanner extends StatelessWidget {
  const _AchievementBanner({required this.data});

  final _BannerData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: data.color.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(color: data.color.withValues(alpha: 0.25), blurRadius: 24),
          const BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration:
                BoxDecoration(color: data.color.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
            child: Icon(data.icon, color: data.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(data.overline.toUpperCase(), style: AppText.overline.copyWith(color: data.color, fontSize: 10)),
                const SizedBox(height: 2),
                Text(data.title, style: AppText.headline),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
