import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('nl')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout Trainer'**
  String get appTitle;

  /// No description provided for @tabTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get tabTrain;

  /// No description provided for @tabCheckouts.
  ///
  /// In en, this message translates to:
  /// **'Checkouts'**
  String get tabCheckouts;

  /// No description provided for @tabProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get tabProgress;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Exactly 7 characters, Monday to Sunday
  ///
  /// In en, this message translates to:
  /// **'MTWTFSS'**
  String get weekdayInitials;

  /// No description provided for @timerEach.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s each'**
  String timerEach(int seconds);

  /// No description provided for @noTimer.
  ///
  /// In en, this message translates to:
  /// **'no timer'**
  String get noTimer;

  /// No description provided for @quickRoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} checkouts · {timer}'**
  String quickRoundSubtitle(int count, String timer);

  /// No description provided for @weakSpotsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Drill your misses'**
  String get weakSpotsEmpty;

  /// No description provided for @weakSpotsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} to fix'**
  String weakSpotsCount(int count);

  /// No description provided for @endlessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chase a streak'**
  String get endlessSubtitle;

  /// No description provided for @coffeeFooter.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the app? Buy me a coffee'**
  String get coffeeFooter;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get dailyGoal;

  /// No description provided for @dailyGoalDone.
  ///
  /// In en, this message translates to:
  /// **'Daily goal smashed'**
  String get dailyGoalDone;

  /// No description provided for @dailyGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} checkouts today'**
  String dailyGoalProgress(int done, int goal);

  /// No description provided for @startQuickRound.
  ///
  /// In en, this message translates to:
  /// **'Start quick round'**
  String get startQuickRound;

  /// No description provided for @quickRoundOverline.
  ///
  /// In en, this message translates to:
  /// **'QUICK ROUND'**
  String get quickRoundOverline;

  /// No description provided for @startTraining.
  ///
  /// In en, this message translates to:
  /// **'Start training'**
  String get startTraining;

  /// No description provided for @modeQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick Round'**
  String get modeQuick;

  /// No description provided for @modeWeakSpots.
  ///
  /// In en, this message translates to:
  /// **'Weak Spots'**
  String get modeWeakSpots;

  /// No description provided for @modeEndless.
  ///
  /// In en, this message translates to:
  /// **'Endless'**
  String get modeEndless;

  /// No description provided for @resultCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout!'**
  String get resultCheckout;

  /// No description provided for @resultOffRoute.
  ///
  /// In en, this message translates to:
  /// **'Not the pro route'**
  String get resultOffRoute;

  /// No description provided for @resultBust.
  ///
  /// In en, this message translates to:
  /// **'Bust'**
  String get resultBust;

  /// No description provided for @resultTimeout.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up'**
  String get resultTimeout;

  /// No description provided for @resultRevealed.
  ///
  /// In en, this message translates to:
  /// **'Revealed'**
  String get resultRevealed;

  /// No description provided for @masteryNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get masteryNew;

  /// No description provided for @masteryStruggling.
  ///
  /// In en, this message translates to:
  /// **'Struggling'**
  String get masteryStruggling;

  /// No description provided for @masteryLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get masteryLearning;

  /// No description provided for @masteryMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get masteryMastered;

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get endSession;

  /// No description provided for @showAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get showAnswer;

  /// No description provided for @checkoutCaps.
  ///
  /// In en, this message translates to:
  /// **'CHECKOUT'**
  String get checkoutCaps;

  /// No description provided for @inARow.
  ///
  /// In en, this message translates to:
  /// **'{count} in a row'**
  String inARow(int count);

  /// No description provided for @dartN.
  ///
  /// In en, this message translates to:
  /// **'DART {n}'**
  String dartN(int n);

  /// No description provided for @bustCaps.
  ///
  /// In en, this message translates to:
  /// **'BUST'**
  String get bustCaps;

  /// No description provided for @outCaps.
  ///
  /// In en, this message translates to:
  /// **'OUT'**
  String get outCaps;

  /// No description provided for @leftCaps.
  ///
  /// In en, this message translates to:
  /// **'{n} LEFT'**
  String leftCaps(int n);

  /// No description provided for @explainTextbook.
  ///
  /// In en, this message translates to:
  /// **'Textbook — that\'s the pro route.'**
  String get explainTextbook;

  /// No description provided for @explainValidOther.
  ///
  /// In en, this message translates to:
  /// **'Valid finish. The pros usually go:'**
  String get explainValidOther;

  /// No description provided for @explainStrict.
  ///
  /// In en, this message translates to:
  /// **'Valid finish, but strict mode wants the pro route:'**
  String get explainStrict;

  /// No description provided for @whyLeaveOne.
  ///
  /// In en, this message translates to:
  /// **'You can\'t leave 1.'**
  String get whyLeaveOne;

  /// No description provided for @whyOver.
  ///
  /// In en, this message translates to:
  /// **'You went over.'**
  String get whyOver;

  /// No description provided for @whyDouble.
  ///
  /// In en, this message translates to:
  /// **'You must finish on a double.'**
  String get whyDouble;

  /// No description provided for @whyThreeDarts.
  ///
  /// In en, this message translates to:
  /// **'Three darts gone.'**
  String get whyThreeDarts;

  /// No description provided for @explainBust.
  ///
  /// In en, this message translates to:
  /// **'{reason} The pro route:'**
  String explainBust(String reason);

  /// No description provided for @explainTimeout.
  ///
  /// In en, this message translates to:
  /// **'Out of time. The pro route:'**
  String get explainTimeout;

  /// No description provided for @explainRevealed.
  ///
  /// In en, this message translates to:
  /// **'Here\'s the pro route:'**
  String get explainRevealed;

  /// No description provided for @yourDarts.
  ///
  /// In en, this message translates to:
  /// **'YOUR DARTS'**
  String get yourDarts;

  /// No description provided for @seeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get seeResults;

  /// No description provided for @nextCheckout.
  ///
  /// In en, this message translates to:
  /// **'Next checkout'**
  String get nextCheckout;

  /// No description provided for @achievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked'**
  String get achievementUnlocked;

  /// No description provided for @rankUp.
  ///
  /// In en, this message translates to:
  /// **'Rank up'**
  String get rankUp;

  /// No description provided for @rankPub.
  ///
  /// In en, this message translates to:
  /// **'Pub Player'**
  String get rankPub;

  /// No description provided for @rankClub.
  ///
  /// In en, this message translates to:
  /// **'Club Player'**
  String get rankClub;

  /// No description provided for @rankCounty.
  ///
  /// In en, this message translates to:
  /// **'County'**
  String get rankCounty;

  /// No description provided for @rankPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get rankPro;

  /// No description provided for @rankWorldChampion.
  ///
  /// In en, this message translates to:
  /// **'World Champion'**
  String get rankWorldChampion;

  /// No description provided for @summaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No darts thrown'**
  String get summaryEmpty;

  /// No description provided for @summaryPerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect round!'**
  String get summaryPerfect;

  /// No description provided for @summarySharp.
  ///
  /// In en, this message translates to:
  /// **'Sharp finishing'**
  String get summarySharp;

  /// No description provided for @summarySolid.
  ///
  /// In en, this message translates to:
  /// **'Solid work'**
  String get summarySolid;

  /// No description provided for @summaryKeepAtIt.
  ///
  /// In en, this message translates to:
  /// **'Keep at it'**
  String get summaryKeepAtIt;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @avgFinish.
  ///
  /// In en, this message translates to:
  /// **'Avg. finish'**
  String get avgFinish;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreak;

  /// No description provided for @learnThese.
  ///
  /// In en, this message translates to:
  /// **'Learn these ({count})'**
  String learnThese(int count);

  /// No description provided for @allCheckouts.
  ///
  /// In en, this message translates to:
  /// **'All checkouts'**
  String get allCheckouts;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @correctOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total}'**
  String correctOfTotal(int correct, int total);

  /// No description provided for @achFirstCheckoutName.
  ///
  /// In en, this message translates to:
  /// **'First Blood'**
  String get achFirstCheckoutName;

  /// No description provided for @achFirstCheckoutDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete your first checkout'**
  String get achFirstCheckoutDesc;

  /// No description provided for @achStreak10Name.
  ///
  /// In en, this message translates to:
  /// **'On Fire'**
  String get achStreak10Name;

  /// No description provided for @achStreak10Desc.
  ///
  /// In en, this message translates to:
  /// **'Get 10 correct in a row'**
  String get achStreak10Desc;

  /// No description provided for @achStreak25Name.
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get achStreak25Name;

  /// No description provided for @achStreak25Desc.
  ///
  /// In en, this message translates to:
  /// **'Get 25 correct in a row'**
  String get achStreak25Desc;

  /// No description provided for @achDaily7Name.
  ///
  /// In en, this message translates to:
  /// **'Weekly Warrior'**
  String get achDaily7Name;

  /// No description provided for @achDaily7Desc.
  ///
  /// In en, this message translates to:
  /// **'Practice 7 consecutive days'**
  String get achDaily7Desc;

  /// No description provided for @achDaily30Name.
  ///
  /// In en, this message translates to:
  /// **'Monthly Master'**
  String get achDaily30Name;

  /// No description provided for @achDaily30Desc.
  ///
  /// In en, this message translates to:
  /// **'Practice 30 consecutive days'**
  String get achDaily30Desc;

  /// No description provided for @achAccuracy90Name.
  ///
  /// In en, this message translates to:
  /// **'Sharp Shooter'**
  String get achAccuracy90Name;

  /// No description provided for @achAccuracy90Desc.
  ///
  /// In en, this message translates to:
  /// **'90% accuracy (min. 50 attempts)'**
  String get achAccuracy90Desc;

  /// No description provided for @achMaster170Name.
  ///
  /// In en, this message translates to:
  /// **'Big Fish'**
  String get achMaster170Name;

  /// No description provided for @achMaster170Desc.
  ///
  /// In en, this message translates to:
  /// **'Master the 170 checkout (80%+ on 10+ attempts)'**
  String get achMaster170Desc;

  /// No description provided for @achSpeedDemonName.
  ///
  /// In en, this message translates to:
  /// **'Speed Demon'**
  String get achSpeedDemonName;

  /// No description provided for @achSpeedDemonDesc.
  ///
  /// In en, this message translates to:
  /// **'Answer correctly in under 3 seconds'**
  String get achSpeedDemonDesc;

  /// No description provided for @achCenturyName.
  ///
  /// In en, this message translates to:
  /// **'Century'**
  String get achCenturyName;

  /// No description provided for @achCenturyDesc.
  ///
  /// In en, this message translates to:
  /// **'100 correct checkouts in total'**
  String get achCenturyDesc;

  /// No description provided for @achHalfMillenniumName.
  ///
  /// In en, this message translates to:
  /// **'Half Millennium'**
  String get achHalfMillenniumName;

  /// No description provided for @achHalfMillenniumDesc.
  ///
  /// In en, this message translates to:
  /// **'500 correct checkouts in total'**
  String get achHalfMillenniumDesc;

  /// No description provided for @achAllCheckoutsName.
  ///
  /// In en, this message translates to:
  /// **'Completionist'**
  String get achAllCheckoutsName;

  /// No description provided for @achAllCheckoutsDesc.
  ///
  /// In en, this message translates to:
  /// **'Practice every checkout at least once'**
  String get achAllCheckoutsDesc;

  /// No description provided for @achNightOwlName.
  ///
  /// In en, this message translates to:
  /// **'Night Owl'**
  String get achNightOwlName;

  /// No description provided for @achNightOwlDesc.
  ///
  /// In en, this message translates to:
  /// **'Practice after midnight'**
  String get achNightOwlDesc;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterTwoDart.
  ///
  /// In en, this message translates to:
  /// **'2-dart'**
  String get filterTwoDart;

  /// No description provided for @filterThreeDart.
  ///
  /// In en, this message translates to:
  /// **'3-dart'**
  String get filterThreeDart;

  /// No description provided for @filterWeak.
  ///
  /// In en, this message translates to:
  /// **'Needs work'**
  String get filterWeak;

  /// No description provided for @filterCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get filterCustom;

  /// No description provided for @finishesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} finishes'**
  String finishesCount(int count);

  /// No description provided for @searchScore.
  ///
  /// In en, this message translates to:
  /// **'Search a score'**
  String get searchScore;

  /// No description provided for @emptyWeak.
  ///
  /// In en, this message translates to:
  /// **'Nothing to fix yet.\nTrain a few rounds and your misses show up here.'**
  String get emptyWeak;

  /// No description provided for @emptyCustom.
  ///
  /// In en, this message translates to:
  /// **'No custom routes.\nTap any checkout to set your own preferred route.'**
  String get emptyCustom;

  /// No description provided for @emptySearch.
  ///
  /// In en, this message translates to:
  /// **'No checkout for that score.'**
  String get emptySearch;

  /// No description provided for @customCaps.
  ///
  /// In en, this message translates to:
  /// **'CUSTOM'**
  String get customCaps;

  /// No description provided for @yourRoute.
  ///
  /// In en, this message translates to:
  /// **'YOUR ROUTE'**
  String get yourRoute;

  /// No description provided for @proRoute.
  ///
  /// In en, this message translates to:
  /// **'PRO ROUTE'**
  String get proRoute;

  /// No description provided for @defaultPrefix.
  ///
  /// In en, this message translates to:
  /// **'Default: '**
  String get defaultPrefix;

  /// No description provided for @attempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get attempts;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @avgTime.
  ///
  /// In en, this message translates to:
  /// **'Avg. time'**
  String get avgTime;

  /// No description provided for @changeRoute.
  ///
  /// In en, this message translates to:
  /// **'Change route'**
  String get changeRoute;

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get resetToDefault;

  /// No description provided for @validCheckout.
  ///
  /// In en, this message translates to:
  /// **'Valid checkout'**
  String get validCheckout;

  /// No description provided for @mustFinishDouble.
  ///
  /// In en, this message translates to:
  /// **'Must finish on a double'**
  String get mustFinishDouble;

  /// No description provided for @bustUndo.
  ///
  /// In en, this message translates to:
  /// **'Bust — undo and try again'**
  String get bustUndo;

  /// No description provided for @enterDarts.
  ///
  /// In en, this message translates to:
  /// **'Enter up to three darts'**
  String get enterDarts;

  /// No description provided for @nLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} left'**
  String nLeft(int n);

  /// No description provided for @routeFor.
  ///
  /// In en, this message translates to:
  /// **'Route for {score}'**
  String routeFor(int score);

  /// No description provided for @saveRoute.
  ///
  /// In en, this message translates to:
  /// **'Save route'**
  String get saveRoute;

  /// No description provided for @checkoutsThrown.
  ///
  /// In en, this message translates to:
  /// **'Checkouts thrown'**
  String get checkoutsThrown;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get accuracy;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @masteryMap.
  ///
  /// In en, this message translates to:
  /// **'Mastery map'**
  String get masteryMap;

  /// No description provided for @masteredCount.
  ///
  /// In en, this message translates to:
  /// **'{count} mastered'**
  String masteredCount(int count);

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @noDartsYet.
  ///
  /// In en, this message translates to:
  /// **'No darts thrown yet'**
  String get noDartsYet;

  /// No description provided for @activityEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your daily activity shows up here.'**
  String get activityEmpty;

  /// No description provided for @unlockedCaps.
  ///
  /// In en, this message translates to:
  /// **'UNLOCKED'**
  String get unlockedCaps;

  /// No description provided for @lockedCaps.
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get lockedCaps;

  /// No description provided for @training.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get training;

  /// No description provided for @timerPerCheckout.
  ///
  /// In en, this message translates to:
  /// **'Timer per checkout'**
  String get timerPerCheckout;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @secondsShort.
  ///
  /// In en, this message translates to:
  /// **'{n}s'**
  String secondsShort(int n);

  /// No description provided for @roundLength.
  ///
  /// In en, this message translates to:
  /// **'Round length'**
  String get roundLength;

  /// No description provided for @scoreRange.
  ///
  /// In en, this message translates to:
  /// **'Score range'**
  String get scoreRange;

  /// No description provided for @dartsNeeded.
  ///
  /// In en, this message translates to:
  /// **'Darts needed'**
  String get dartsNeeded;

  /// No description provided for @dartsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get dartsAll;

  /// No description provided for @dartsOneTwo.
  ///
  /// In en, this message translates to:
  /// **'1–2 darts'**
  String get dartsOneTwo;

  /// No description provided for @dartsThree.
  ///
  /// In en, this message translates to:
  /// **'3 darts'**
  String get dartsThree;

  /// No description provided for @strictMode.
  ///
  /// In en, this message translates to:
  /// **'Strict mode'**
  String get strictMode;

  /// No description provided for @strictModeSub.
  ///
  /// In en, this message translates to:
  /// **'Only the pro route counts, not any valid finish'**
  String get strictModeSub;

  /// No description provided for @checkoutsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Checkouts per day'**
  String get checkoutsPerDay;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get haptics;

  /// No description provided for @hapticsSub.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on taps, finishes and the last seconds'**
  String get hapticsSub;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @buyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a coffee'**
  String get buyCoffee;

  /// No description provided for @buyCoffeeSub.
  ///
  /// In en, this message translates to:
  /// **'Support the development of this app'**
  String get buyCoffeeSub;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset all progress'**
  String get resetAll;

  /// No description provided for @resetAllSub.
  ///
  /// In en, this message translates to:
  /// **'Statistics, points, streaks and achievements'**
  String get resetAllSub;

  /// No description provided for @resetConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset all progress?'**
  String get resetConfirmTitle;

  /// No description provided for @resetConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your statistics, checkout history, points, streaks and achievements. Custom routes are kept.'**
  String get resetConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetDone.
  ///
  /// In en, this message translates to:
  /// **'All progress has been reset'**
  String get resetDone;

  /// No description provided for @rankCaps.
  ///
  /// In en, this message translates to:
  /// **'RANK'**
  String get rankCaps;

  /// No description provided for @pointsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} points'**
  String pointsCount(int count);

  /// No description provided for @topRank.
  ///
  /// In en, this message translates to:
  /// **'Top rank reached'**
  String get topRank;

  /// No description provided for @ptsToNext.
  ///
  /// In en, this message translates to:
  /// **'{points} pts to {rank}'**
  String ptsToNext(int points, String rank);

  /// No description provided for @dayCaps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{DAY} other{DAYS}}'**
  String dayCaps(int count);

  /// No description provided for @modSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get modSingle;

  /// No description provided for @modDouble.
  ///
  /// In en, this message translates to:
  /// **'Double'**
  String get modDouble;

  /// No description provided for @modTreble.
  ///
  /// In en, this message translates to:
  /// **'Treble'**
  String get modTreble;

  /// No description provided for @undoLastDart.
  ///
  /// In en, this message translates to:
  /// **'Undo last dart'**
  String get undoLastDart;

  /// No description provided for @outerCaps.
  ///
  /// In en, this message translates to:
  /// **'OUTER'**
  String get outerCaps;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
