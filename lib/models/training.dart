import 'package:flutter/material.dart';

enum TrainingMode {
  quick,
  weakSpots,
  endless;

  String get title {
    switch (this) {
      case TrainingMode.quick:
        return 'Quick Round';
      case TrainingMode.weakSpots:
        return 'Weak Spots';
      case TrainingMode.endless:
        return 'Endless';
    }
  }

  IconData get icon {
    switch (this) {
      case TrainingMode.quick:
        return Icons.bolt_rounded;
      case TrainingMode.weakSpots:
        return Icons.track_changes_rounded;
      case TrainingMode.endless:
        return Icons.all_inclusive_rounded;
    }
  }

  bool get hasFixedLength => this != TrainingMode.endless;
}

enum ResultKind { checkout, offRoute, bust, timeout, skipped }

extension ResultKindText on ResultKind {
  bool get isCorrect => this == ResultKind.checkout;

  String get title {
    switch (this) {
      case ResultKind.checkout:
        return 'Checkout!';
      case ResultKind.offRoute:
        return 'Not the pro route';
      case ResultKind.bust:
        return 'Bust';
      case ResultKind.timeout:
        return "Time's up";
      case ResultKind.skipped:
        return 'Revealed';
    }
  }
}

class AttemptResult {
  AttemptResult({
    required this.score,
    required this.darts,
    required this.route,
    required this.kind,
    required this.timeMs,
    required this.points,
  });

  final int score;
  final List<String> darts;
  final List<String> route;
  final ResultKind kind;
  final int timeMs;
  final int points;

  bool get correct => kind.isCorrect;
}

class SessionSummaryArgs {
  SessionSummaryArgs({required this.mode, required this.results, required this.bestStreak});

  final TrainingMode mode;
  final List<AttemptResult> results;
  final int bestStreak;
}
