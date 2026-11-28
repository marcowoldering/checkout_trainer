import 'package:checout_trainer/l10n/app_localizations.dart';
import 'package:checout_trainer/models/achievement.dart';
import 'package:checout_trainer/models/player_rank.dart';
import 'package:checout_trainer/models/training.dart';
import 'package:checout_trainer/widgets/dart_keypad.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

export 'package:checout_trainer/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// External donation links are hidden on iOS (App Store guideline 3.1.1).
bool get showDonationLink => defaultTargetPlatform != TargetPlatform.iOS;

extension AppLocalizationsX on AppLocalizations {
  String weekdayInitial(int weekday) => weekdayInitials[(weekday - 1).clamp(0, 6)];

  String modifierLabel(DartModifier m) => switch (m) {
        DartModifier.single => modSingle,
        DartModifier.double => modDouble,
        DartModifier.treble => modTreble,
      };

  String modeTitle(TrainingMode mode) => switch (mode) {
        TrainingMode.quick => modeQuick,
        TrainingMode.weakSpots => modeWeakSpots,
        TrainingMode.endless => modeEndless,
      };

  String resultTitle(ResultKind kind) => switch (kind) {
        ResultKind.checkout => resultCheckout,
        ResultKind.offRoute => resultOffRoute,
        ResultKind.bust => resultBust,
        ResultKind.timeout => resultTimeout,
        ResultKind.skipped => resultRevealed,
      };

  /// [level] is the stored mastery key ('New', 'Struggling', 'Learning', 'Mastered').
  String mastery(String level) => switch (level) {
        'Mastered' => masteryMastered,
        'Learning' => masteryLearning,
        'Struggling' => masteryStruggling,
        _ => masteryNew,
      };

  String rankName(PlayerRank rank) => switch (rank.index) {
        0 => rankPub,
        1 => rankClub,
        2 => rankCounty,
        3 => rankPro,
        _ => rankWorldChampion,
      };

  String achievementName(Achievement a) => switch (a.id) {
        'first_checkout' => achFirstCheckoutName,
        'streak_10' => achStreak10Name,
        'streak_25' => achStreak25Name,
        'daily_7' => achDaily7Name,
        'daily_30' => achDaily30Name,
        'accuracy_90' => achAccuracy90Name,
        'master_170' => achMaster170Name,
        'speed_demon' => achSpeedDemonName,
        'century' => achCenturyName,
        'half_millennium' => achHalfMillenniumName,
        'all_checkouts' => achAllCheckoutsName,
        'night_owl' => achNightOwlName,
        _ => a.name,
      };

  String achievementDescription(Achievement a) => switch (a.id) {
        'first_checkout' => achFirstCheckoutDesc,
        'streak_10' => achStreak10Desc,
        'streak_25' => achStreak25Desc,
        'daily_7' => achDaily7Desc,
        'daily_30' => achDaily30Desc,
        'accuracy_90' => achAccuracy90Desc,
        'master_170' => achMaster170Desc,
        'speed_demon' => achSpeedDemonDesc,
        'century' => achCenturyDesc,
        'half_millennium' => achHalfMillenniumDesc,
        'all_checkouts' => achAllCheckoutsDesc,
        'night_owl' => achNightOwlDesc,
        _ => a.description,
      };
}
