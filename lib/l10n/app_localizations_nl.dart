// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Checkout Trainer';

  @override
  String get tabTrain => 'Trainen';

  @override
  String get tabCheckouts => 'Checkouts';

  @override
  String get tabProgress => 'Voortgang';

  @override
  String get settings => 'Instellingen';

  @override
  String get back => 'Terug';

  @override
  String get weekdayInitials => 'MDWDVZZ';

  @override
  String timerEach(int seconds) {
    return '${seconds}s per stuk';
  }

  @override
  String get noTimer => 'geen timer';

  @override
  String quickRoundSubtitle(int count, String timer) {
    return '$count checkouts · $timer';
  }

  @override
  String get weakSpotsEmpty => 'Oefen je missers';

  @override
  String weakSpotsCount(int count) {
    return '$count te verbeteren';
  }

  @override
  String get endlessSubtitle => 'Jaag op een reeks';

  @override
  String get coffeeFooter => 'Fijne app? Trakteer me op een koffie';

  @override
  String get dailyGoal => 'Dagdoel';

  @override
  String get dailyGoalDone => 'Dagdoel gehaald';

  @override
  String dailyGoalProgress(int done, int goal) {
    return '$done van $goal checkouts vandaag';
  }

  @override
  String get startQuickRound => 'Start snelle ronde';

  @override
  String get quickRoundOverline => 'SNELLE RONDE';

  @override
  String get startTraining => 'Start training';

  @override
  String get modeQuick => 'Snelle ronde';

  @override
  String get modeWeakSpots => 'Zwakke plekken';

  @override
  String get modeEndless => 'Eindeloos';

  @override
  String get resultCheckout => 'Checkout!';

  @override
  String get resultOffRoute => 'Niet de pro-route';

  @override
  String get resultBust => 'Bust';

  @override
  String get resultTimeout => 'Tijd is om';

  @override
  String get resultRevealed => 'Getoond';

  @override
  String get masteryNew => 'Nieuw';

  @override
  String get masteryStruggling => 'Lastig';

  @override
  String get masteryLearning => 'Lerend';

  @override
  String get masteryMastered => 'Beheerst';

  @override
  String get endSession => 'Sessie stoppen';

  @override
  String get showAnswer => 'Toon antwoord';

  @override
  String get checkoutCaps => 'CHECKOUT';

  @override
  String inARow(int count) {
    return '$count op rij';
  }

  @override
  String dartN(int n) {
    return 'PIJL $n';
  }

  @override
  String get bustCaps => 'BUST';

  @override
  String get outCaps => 'UIT';

  @override
  String leftCaps(int n) {
    return 'NOG $n';
  }

  @override
  String get explainTextbook => 'Volgens het boekje — dat is de pro-route.';

  @override
  String get explainValidOther => 'Geldige finish. De pro\'s gooien meestal:';

  @override
  String get explainStrict =>
      'Geldige finish, maar strikte modus wil de pro-route:';

  @override
  String get whyLeaveOne => 'Je mag geen 1 overhouden.';

  @override
  String get whyOver => 'Je gooide er overheen.';

  @override
  String get whyDouble => 'Je moet uitgooien op een dubbel.';

  @override
  String get whyThreeDarts => 'Drie pijlen op.';

  @override
  String explainBust(String reason) {
    return '$reason De pro-route:';
  }

  @override
  String get explainTimeout => 'Tijd is om. De pro-route:';

  @override
  String get explainRevealed => 'Dit is de pro-route:';

  @override
  String get yourDarts => 'JOUW PIJLEN';

  @override
  String get seeResults => 'Bekijk resultaat';

  @override
  String get nextCheckout => 'Volgende checkout';

  @override
  String get achievementUnlocked => 'Prestatie behaald';

  @override
  String get rankUp => 'Nieuwe rang';

  @override
  String get rankPub => 'Kroegspeler';

  @override
  String get rankClub => 'Clubspeler';

  @override
  String get rankCounty => 'Regio';

  @override
  String get rankPro => 'Prof';

  @override
  String get rankWorldChampion => 'Wereldkampioen';

  @override
  String get summaryEmpty => 'Geen pijlen gegooid';

  @override
  String get summaryPerfect => 'Perfecte ronde!';

  @override
  String get summarySharp => 'Scherp uitgegooid';

  @override
  String get summarySolid => 'Degelijk werk';

  @override
  String get summaryKeepAtIt => 'Blijf oefenen';

  @override
  String get points => 'Punten';

  @override
  String get avgFinish => 'Gem. finish';

  @override
  String get bestStreak => 'Beste reeks';

  @override
  String learnThese(int count) {
    return 'Leer deze ($count)';
  }

  @override
  String get allCheckouts => 'Alle checkouts';

  @override
  String get done => 'Klaar';

  @override
  String get playAgain => 'Nog een keer';

  @override
  String correctOfTotal(int correct, int total) {
    return '$correct van $total';
  }

  @override
  String get achFirstCheckoutName => 'Eerste bloed';

  @override
  String get achFirstCheckoutDesc => 'Gooi je eerste checkout';

  @override
  String get achStreak10Name => 'On fire';

  @override
  String get achStreak10Desc => '10 keer goed op rij';

  @override
  String get achStreak25Name => 'Niet te stoppen';

  @override
  String get achStreak25Desc => '25 keer goed op rij';

  @override
  String get achDaily7Name => 'Weekstrijder';

  @override
  String get achDaily7Desc => '7 dagen achter elkaar oefenen';

  @override
  String get achDaily30Name => 'Maandmeester';

  @override
  String get achDaily30Desc => '30 dagen achter elkaar oefenen';

  @override
  String get achAccuracy90Name => 'Scherpschutter';

  @override
  String get achAccuracy90Desc => '90% nauwkeurigheid (min. 50 pogingen)';

  @override
  String get achMaster170Name => 'Big Fish';

  @override
  String get achMaster170Desc => 'Beheers de 170 (80%+ bij 10+ pogingen)';

  @override
  String get achSpeedDemonName => 'Bliksemsnel';

  @override
  String get achSpeedDemonDesc => 'Goed antwoord binnen 3 seconden';

  @override
  String get achCenturyName => 'Honderdtal';

  @override
  String get achCenturyDesc => '100 goede checkouts in totaal';

  @override
  String get achHalfMillenniumName => 'Vijfhonderd';

  @override
  String get achHalfMillenniumDesc => '500 goede checkouts in totaal';

  @override
  String get achAllCheckoutsName => 'Compleet';

  @override
  String get achAllCheckoutsDesc => 'Oefen elke checkout minstens één keer';

  @override
  String get achNightOwlName => 'Nachtuil';

  @override
  String get achNightOwlDesc => 'Oefen na middernacht';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterTwoDart => '2 pijlen';

  @override
  String get filterThreeDart => '3 pijlen';

  @override
  String get filterWeak => 'Werk aan';

  @override
  String get filterCustom => 'Eigen';

  @override
  String finishesCount(int count) {
    return '$count finishes';
  }

  @override
  String get searchScore => 'Zoek een score';

  @override
  String get emptyWeak =>
      'Nog niets te verbeteren.\nTrain een paar rondes en je missers verschijnen hier.';

  @override
  String get emptyCustom =>
      'Geen eigen routes.\nTik op een checkout om je eigen route in te stellen.';

  @override
  String get emptySearch => 'Geen checkout voor die score.';

  @override
  String get customCaps => 'EIGEN';

  @override
  String get yourRoute => 'JOUW ROUTE';

  @override
  String get proRoute => 'PRO-ROUTE';

  @override
  String get defaultPrefix => 'Standaard: ';

  @override
  String get attempts => 'Pogingen';

  @override
  String get success => 'Succes';

  @override
  String get avgTime => 'Gem. tijd';

  @override
  String get changeRoute => 'Route wijzigen';

  @override
  String get resetToDefault => 'Terug naar standaard';

  @override
  String get validCheckout => 'Geldige checkout';

  @override
  String get mustFinishDouble => 'Moet eindigen op een dubbel';

  @override
  String get bustUndo => 'Bust — maak ongedaan en probeer opnieuw';

  @override
  String get enterDarts => 'Voer maximaal drie pijlen in';

  @override
  String nLeft(int n) {
    return 'nog $n';
  }

  @override
  String routeFor(int score) {
    return 'Route voor $score';
  }

  @override
  String get saveRoute => 'Route opslaan';

  @override
  String get checkoutsThrown => 'Checkouts gegooid';

  @override
  String get accuracy => 'Nauwkeurigheid';

  @override
  String get activity => 'Activiteit';

  @override
  String get masteryMap => 'Beheersingskaart';

  @override
  String masteredCount(int count) {
    return '$count beheerst';
  }

  @override
  String get achievements => 'Prestaties';

  @override
  String get noDartsYet => 'Nog geen pijlen gegooid';

  @override
  String get activityEmpty => 'Je dagelijkse activiteit verschijnt hier.';

  @override
  String get unlockedCaps => 'BEHAALD';

  @override
  String get lockedCaps => 'VERGRENDELD';

  @override
  String get training => 'Training';

  @override
  String get timerPerCheckout => 'Timer per checkout';

  @override
  String get off => 'Uit';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String get roundLength => 'Lengte ronde';

  @override
  String get scoreRange => 'Scorebereik';

  @override
  String get dartsNeeded => 'Benodigde pijlen';

  @override
  String get dartsAll => 'Alle';

  @override
  String get dartsOneTwo => '1–2 pijlen';

  @override
  String get dartsThree => '3 pijlen';

  @override
  String get strictMode => 'Strikte modus';

  @override
  String get strictModeSub =>
      'Alleen de pro-route telt, niet elke geldige finish';

  @override
  String get checkoutsPerDay => 'Checkouts per dag';

  @override
  String get feedback => 'Feedback';

  @override
  String get haptics => 'Trillingen';

  @override
  String get hapticsSub =>
      'Trillen bij tikken, finishes en de laatste seconden';

  @override
  String get support => 'Steun';

  @override
  String get buyCoffee => 'Trakteer me op een koffie';

  @override
  String get buyCoffeeSub => 'Steun de ontwikkeling van deze app';

  @override
  String get data => 'Gegevens';

  @override
  String get resetAll => 'Alle voortgang wissen';

  @override
  String get resetAllSub => 'Statistieken, punten, reeksen en prestaties';

  @override
  String get resetConfirmTitle => 'Alle voortgang wissen?';

  @override
  String get resetConfirmBody =>
      'Dit verwijdert definitief je statistieken, checkout-geschiedenis, punten, reeksen en prestaties. Eigen routes blijven bewaard.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get reset => 'Wissen';

  @override
  String get resetDone => 'Alle voortgang is gewist';

  @override
  String get rankCaps => 'RANG';

  @override
  String pointsCount(int count) {
    return '$count punten';
  }

  @override
  String get topRank => 'Hoogste rang bereikt';

  @override
  String ptsToNext(int points, String rank) {
    return '$points ptn tot $rank';
  }

  @override
  String dayCaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DAGEN',
      one: 'DAG',
    );
    return '$_temp0';
  }

  @override
  String get modSingle => 'Enkel';

  @override
  String get modDouble => 'Dubbel';

  @override
  String get modTreble => 'Triple';

  @override
  String get undoLastDart => 'Laatste pijl ongedaan maken';

  @override
  String get outerCaps => 'BUITEN';
}
