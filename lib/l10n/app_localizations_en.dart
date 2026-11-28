// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Checkout Trainer';

  @override
  String get tabTrain => 'Train';

  @override
  String get tabCheckouts => 'Checkouts';

  @override
  String get tabProgress => 'Progress';

  @override
  String get settings => 'Settings';

  @override
  String get back => 'Back';

  @override
  String get weekdayInitials => 'MTWTFSS';

  @override
  String timerEach(int seconds) {
    return '${seconds}s each';
  }

  @override
  String get noTimer => 'no timer';

  @override
  String quickRoundSubtitle(int count, String timer) {
    return '$count checkouts · $timer';
  }

  @override
  String get weakSpotsEmpty => 'Drill your misses';

  @override
  String weakSpotsCount(int count) {
    return '$count to fix';
  }

  @override
  String get endlessSubtitle => 'Chase a streak';

  @override
  String get coffeeFooter => 'Enjoying the app? Buy me a coffee';

  @override
  String get dailyGoal => 'Daily goal';

  @override
  String get dailyGoalDone => 'Daily goal smashed';

  @override
  String dailyGoalProgress(int done, int goal) {
    return '$done of $goal checkouts today';
  }

  @override
  String get startQuickRound => 'Start quick round';

  @override
  String get quickRoundOverline => 'QUICK ROUND';

  @override
  String get startTraining => 'Start training';

  @override
  String get modeQuick => 'Quick Round';

  @override
  String get modeWeakSpots => 'Weak Spots';

  @override
  String get modeEndless => 'Endless';

  @override
  String get resultCheckout => 'Checkout!';

  @override
  String get resultOffRoute => 'Not the pro route';

  @override
  String get resultBust => 'Bust';

  @override
  String get resultTimeout => 'Time\'s up';

  @override
  String get resultRevealed => 'Revealed';

  @override
  String get masteryNew => 'New';

  @override
  String get masteryStruggling => 'Struggling';

  @override
  String get masteryLearning => 'Learning';

  @override
  String get masteryMastered => 'Mastered';

  @override
  String get endSession => 'End session';

  @override
  String get showAnswer => 'Show answer';

  @override
  String get checkoutCaps => 'CHECKOUT';

  @override
  String inARow(int count) {
    return '$count in a row';
  }

  @override
  String dartN(int n) {
    return 'DART $n';
  }

  @override
  String get bustCaps => 'BUST';

  @override
  String get outCaps => 'OUT';

  @override
  String leftCaps(int n) {
    return '$n LEFT';
  }

  @override
  String get explainTextbook => 'Textbook — that\'s the pro route.';

  @override
  String get explainValidOther => 'Valid finish. The pros usually go:';

  @override
  String get explainStrict =>
      'Valid finish, but strict mode wants the pro route:';

  @override
  String get whyLeaveOne => 'You can\'t leave 1.';

  @override
  String get whyOver => 'You went over.';

  @override
  String get whyDouble => 'You must finish on a double.';

  @override
  String get whyThreeDarts => 'Three darts gone.';

  @override
  String explainBust(String reason) {
    return '$reason The pro route:';
  }

  @override
  String get explainTimeout => 'Out of time. The pro route:';

  @override
  String get explainRevealed => 'Here\'s the pro route:';

  @override
  String get yourDarts => 'YOUR DARTS';

  @override
  String get seeResults => 'See results';

  @override
  String get nextCheckout => 'Next checkout';

  @override
  String get achievementUnlocked => 'Achievement unlocked';

  @override
  String get rankUp => 'Rank up';

  @override
  String get rankPub => 'Pub Player';

  @override
  String get rankClub => 'Club Player';

  @override
  String get rankCounty => 'County';

  @override
  String get rankPro => 'Pro';

  @override
  String get rankWorldChampion => 'World Champion';

  @override
  String get summaryEmpty => 'No darts thrown';

  @override
  String get summaryPerfect => 'Perfect round!';

  @override
  String get summarySharp => 'Sharp finishing';

  @override
  String get summarySolid => 'Solid work';

  @override
  String get summaryKeepAtIt => 'Keep at it';

  @override
  String get points => 'Points';

  @override
  String get avgFinish => 'Avg. finish';

  @override
  String get bestStreak => 'Best streak';

  @override
  String learnThese(int count) {
    return 'Learn these ($count)';
  }

  @override
  String get allCheckouts => 'All checkouts';

  @override
  String get done => 'Done';

  @override
  String get playAgain => 'Play again';

  @override
  String correctOfTotal(int correct, int total) {
    return '$correct of $total';
  }

  @override
  String get achFirstCheckoutName => 'First Blood';

  @override
  String get achFirstCheckoutDesc => 'Complete your first checkout';

  @override
  String get achStreak10Name => 'On Fire';

  @override
  String get achStreak10Desc => 'Get 10 correct in a row';

  @override
  String get achStreak25Name => 'Unstoppable';

  @override
  String get achStreak25Desc => 'Get 25 correct in a row';

  @override
  String get achDaily7Name => 'Weekly Warrior';

  @override
  String get achDaily7Desc => 'Practice 7 consecutive days';

  @override
  String get achDaily30Name => 'Monthly Master';

  @override
  String get achDaily30Desc => 'Practice 30 consecutive days';

  @override
  String get achAccuracy90Name => 'Sharp Shooter';

  @override
  String get achAccuracy90Desc => '90% accuracy (min. 50 attempts)';

  @override
  String get achMaster170Name => 'Big Fish';

  @override
  String get achMaster170Desc =>
      'Master the 170 checkout (80%+ on 10+ attempts)';

  @override
  String get achSpeedDemonName => 'Speed Demon';

  @override
  String get achSpeedDemonDesc => 'Answer correctly in under 3 seconds';

  @override
  String get achCenturyName => 'Century';

  @override
  String get achCenturyDesc => '100 correct checkouts in total';

  @override
  String get achHalfMillenniumName => 'Half Millennium';

  @override
  String get achHalfMillenniumDesc => '500 correct checkouts in total';

  @override
  String get achAllCheckoutsName => 'Completionist';

  @override
  String get achAllCheckoutsDesc => 'Practice every checkout at least once';

  @override
  String get achNightOwlName => 'Night Owl';

  @override
  String get achNightOwlDesc => 'Practice after midnight';

  @override
  String get filterAll => 'All';

  @override
  String get filterTwoDart => '2-dart';

  @override
  String get filterThreeDart => '3-dart';

  @override
  String get filterWeak => 'Needs work';

  @override
  String get filterCustom => 'Custom';

  @override
  String finishesCount(int count) {
    return '$count finishes';
  }

  @override
  String get searchScore => 'Search a score';

  @override
  String get emptyWeak =>
      'Nothing to fix yet.\nTrain a few rounds and your misses show up here.';

  @override
  String get emptyCustom =>
      'No custom routes.\nTap any checkout to set your own preferred route.';

  @override
  String get emptySearch => 'No checkout for that score.';

  @override
  String get customCaps => 'CUSTOM';

  @override
  String get yourRoute => 'YOUR ROUTE';

  @override
  String get proRoute => 'PRO ROUTE';

  @override
  String get defaultPrefix => 'Default: ';

  @override
  String get attempts => 'Attempts';

  @override
  String get success => 'Success';

  @override
  String get avgTime => 'Avg. time';

  @override
  String get changeRoute => 'Change route';

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String get validCheckout => 'Valid checkout';

  @override
  String get mustFinishDouble => 'Must finish on a double';

  @override
  String get bustUndo => 'Bust — undo and try again';

  @override
  String get enterDarts => 'Enter up to three darts';

  @override
  String nLeft(int n) {
    return '$n left';
  }

  @override
  String routeFor(int score) {
    return 'Route for $score';
  }

  @override
  String get saveRoute => 'Save route';

  @override
  String get checkoutsThrown => 'Checkouts thrown';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get activity => 'Activity';

  @override
  String get masteryMap => 'Mastery map';

  @override
  String masteredCount(int count) {
    return '$count mastered';
  }

  @override
  String get achievements => 'Achievements';

  @override
  String get noDartsYet => 'No darts thrown yet';

  @override
  String get activityEmpty => 'Your daily activity shows up here.';

  @override
  String get unlockedCaps => 'UNLOCKED';

  @override
  String get lockedCaps => 'LOCKED';

  @override
  String get training => 'Training';

  @override
  String get timerPerCheckout => 'Timer per checkout';

  @override
  String get off => 'Off';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String get roundLength => 'Round length';

  @override
  String get scoreRange => 'Score range';

  @override
  String get dartsNeeded => 'Darts needed';

  @override
  String get dartsAll => 'All';

  @override
  String get dartsOneTwo => '1–2 darts';

  @override
  String get dartsThree => '3 darts';

  @override
  String get strictMode => 'Strict mode';

  @override
  String get strictModeSub => 'Only the pro route counts, not any valid finish';

  @override
  String get checkoutsPerDay => 'Checkouts per day';

  @override
  String get feedback => 'Feedback';

  @override
  String get haptics => 'Haptics';

  @override
  String get hapticsSub => 'Vibrate on taps, finishes and the last seconds';

  @override
  String get support => 'Support';

  @override
  String get buyCoffee => 'Buy me a coffee';

  @override
  String get buyCoffeeSub => 'Support the development of this app';

  @override
  String get data => 'Data';

  @override
  String get resetAll => 'Reset all progress';

  @override
  String get resetAllSub => 'Statistics, points, streaks and achievements';

  @override
  String get resetConfirmTitle => 'Reset all progress?';

  @override
  String get resetConfirmBody =>
      'This permanently deletes your statistics, checkout history, points, streaks and achievements. Custom routes are kept.';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get resetDone => 'All progress has been reset';

  @override
  String get rankCaps => 'RANK';

  @override
  String pointsCount(int count) {
    return '$count points';
  }

  @override
  String get topRank => 'Top rank reached';

  @override
  String ptsToNext(int points, String rank) {
    return '$points pts to $rank';
  }

  @override
  String dayCaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DAYS',
      one: 'DAY',
    );
    return '$_temp0';
  }

  @override
  String get modSingle => 'Single';

  @override
  String get modDouble => 'Double';

  @override
  String get modTreble => 'Treble';

  @override
  String get undoLastDart => 'Undo last dart';

  @override
  String get outerCaps => 'OUTER';
}
