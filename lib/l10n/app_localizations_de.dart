// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Checkout Trainer';

  @override
  String get tabTrain => 'Training';

  @override
  String get tabCheckouts => 'Checkouts';

  @override
  String get tabProgress => 'Fortschritt';

  @override
  String get settings => 'Einstellungen';

  @override
  String get back => 'Zurück';

  @override
  String get weekdayInitials => 'MDMDFSS';

  @override
  String timerEach(int seconds) {
    return 'je ${seconds}s';
  }

  @override
  String get noTimer => 'ohne Timer';

  @override
  String quickRoundSubtitle(int count, String timer) {
    return '$count Checkouts · $timer';
  }

  @override
  String get weakSpotsEmpty => 'Fehler gezielt üben';

  @override
  String weakSpotsCount(int count) {
    return '$count zu verbessern';
  }

  @override
  String get endlessSubtitle => 'Jage eine Serie';

  @override
  String get coffeeFooter => 'Gefällt dir die App? Spendier mir einen Kaffee';

  @override
  String get dailyGoal => 'Tagesziel';

  @override
  String get dailyGoalDone => 'Tagesziel geschafft';

  @override
  String dailyGoalProgress(int done, int goal) {
    return '$done von $goal Checkouts heute';
  }

  @override
  String get startQuickRound => 'Schnelle Runde starten';

  @override
  String get quickRoundOverline => 'SCHNELLE RUNDE';

  @override
  String get startTraining => 'Training starten';

  @override
  String get modeQuick => 'Schnelle Runde';

  @override
  String get modeWeakSpots => 'Schwachstellen';

  @override
  String get modeEndless => 'Endlos';

  @override
  String get resultCheckout => 'Checkout!';

  @override
  String get resultOffRoute => 'Nicht der Profi-Weg';

  @override
  String get resultBust => 'Überworfen';

  @override
  String get resultTimeout => 'Zeit abgelaufen';

  @override
  String get resultRevealed => 'Aufgedeckt';

  @override
  String get masteryNew => 'Neu';

  @override
  String get masteryStruggling => 'Schwierig';

  @override
  String get masteryLearning => 'Im Lernen';

  @override
  String get masteryMastered => 'Gemeistert';

  @override
  String get endSession => 'Sitzung beenden';

  @override
  String get showAnswer => 'Antwort zeigen';

  @override
  String get checkoutCaps => 'CHECKOUT';

  @override
  String inARow(int count) {
    return '$count in Folge';
  }

  @override
  String dartN(int n) {
    return 'DART $n';
  }

  @override
  String get bustCaps => 'BUST';

  @override
  String get outCaps => 'AUS';

  @override
  String leftCaps(int n) {
    return 'NOCH $n';
  }

  @override
  String get explainTextbook => 'Wie aus dem Lehrbuch — das ist der Profi-Weg.';

  @override
  String get explainValidOther => 'Gültiges Finish. Die Profis werfen meist:';

  @override
  String get explainStrict =>
      'Gültiges Finish, aber der strenge Modus will den Profi-Weg:';

  @override
  String get whyLeaveOne => 'Du darfst nicht auf 1 stehen bleiben.';

  @override
  String get whyOver => 'Du hast überworfen.';

  @override
  String get whyDouble => 'Du musst mit einem Doppel beenden.';

  @override
  String get whyThreeDarts => 'Drei Darts geworfen.';

  @override
  String explainBust(String reason) {
    return '$reason Der Profi-Weg:';
  }

  @override
  String get explainTimeout => 'Zeit abgelaufen. Der Profi-Weg:';

  @override
  String get explainRevealed => 'Das ist der Profi-Weg:';

  @override
  String get yourDarts => 'DEINE DARTS';

  @override
  String get seeResults => 'Ergebnis ansehen';

  @override
  String get nextCheckout => 'Nächster Checkout';

  @override
  String get achievementUnlocked => 'Erfolg freigeschaltet';

  @override
  String get rankUp => 'Aufgestiegen';

  @override
  String get rankPub => 'Kneipenspieler';

  @override
  String get rankClub => 'Vereinsspieler';

  @override
  String get rankCounty => 'Liga';

  @override
  String get rankPro => 'Profi';

  @override
  String get rankWorldChampion => 'Weltmeister';

  @override
  String get summaryEmpty => 'Keine Darts geworfen';

  @override
  String get summaryPerfect => 'Perfekte Runde!';

  @override
  String get summarySharp => 'Starkes Finish';

  @override
  String get summarySolid => 'Solide Arbeit';

  @override
  String get summaryKeepAtIt => 'Bleib dran';

  @override
  String get points => 'Punkte';

  @override
  String get avgFinish => 'Ø Finish';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String learnThese(int count) {
    return 'Lerne diese ($count)';
  }

  @override
  String get allCheckouts => 'Alle Checkouts';

  @override
  String get done => 'Fertig';

  @override
  String get playAgain => 'Nochmal';

  @override
  String correctOfTotal(int correct, int total) {
    return '$correct von $total';
  }

  @override
  String get achFirstCheckoutName => 'Erster Treffer';

  @override
  String get achFirstCheckoutDesc => 'Schaffe deinen ersten Checkout';

  @override
  String get achStreak10Name => 'Heiß gelaufen';

  @override
  String get achStreak10Desc => '10 richtig in Folge';

  @override
  String get achStreak25Name => 'Unaufhaltsam';

  @override
  String get achStreak25Desc => '25 richtig in Folge';

  @override
  String get achDaily7Name => 'Wochenkrieger';

  @override
  String get achDaily7Desc => '7 Tage am Stück üben';

  @override
  String get achDaily30Name => 'Monatsmeister';

  @override
  String get achDaily30Desc => '30 Tage am Stück üben';

  @override
  String get achAccuracy90Name => 'Scharfschütze';

  @override
  String get achAccuracy90Desc => '90 % Trefferquote (mind. 50 Versuche)';

  @override
  String get achMaster170Name => 'Big Fish';

  @override
  String get achMaster170Desc => 'Meistere die 170 (80 %+ bei 10+ Versuchen)';

  @override
  String get achSpeedDemonName => 'Blitzschnell';

  @override
  String get achSpeedDemonDesc => 'Richtig in unter 3 Sekunden';

  @override
  String get achCenturyName => 'Hunderter';

  @override
  String get achCenturyDesc => '100 richtige Checkouts insgesamt';

  @override
  String get achHalfMillenniumName => 'Fünfhundert';

  @override
  String get achHalfMillenniumDesc => '500 richtige Checkouts insgesamt';

  @override
  String get achAllCheckoutsName => 'Komplettist';

  @override
  String get achAllCheckoutsDesc => 'Übe jeden Checkout mindestens einmal';

  @override
  String get achNightOwlName => 'Nachteule';

  @override
  String get achNightOwlDesc => 'Übe nach Mitternacht';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterTwoDart => '2 Darts';

  @override
  String get filterThreeDart => '3 Darts';

  @override
  String get filterWeak => 'Üben';

  @override
  String get filterCustom => 'Eigene';

  @override
  String finishesCount(int count) {
    return '$count Finishes';
  }

  @override
  String get searchScore => 'Score suchen';

  @override
  String get emptyWeak =>
      'Noch nichts zu verbessern.\nSpiele ein paar Runden, dann erscheinen deine Fehler hier.';

  @override
  String get emptyCustom =>
      'Keine eigenen Wege.\nTippe auf einen Checkout, um deinen Weg festzulegen.';

  @override
  String get emptySearch => 'Kein Checkout für diesen Score.';

  @override
  String get customCaps => 'EIGENER';

  @override
  String get yourRoute => 'DEIN WEG';

  @override
  String get proRoute => 'PROFI-WEG';

  @override
  String get defaultPrefix => 'Standard: ';

  @override
  String get attempts => 'Versuche';

  @override
  String get success => 'Erfolg';

  @override
  String get avgTime => 'Ø Zeit';

  @override
  String get changeRoute => 'Weg ändern';

  @override
  String get resetToDefault => 'Auf Standard zurücksetzen';

  @override
  String get validCheckout => 'Gültiger Checkout';

  @override
  String get mustFinishDouble => 'Muss mit einem Doppel enden';

  @override
  String get bustUndo => 'Überworfen — rückgängig machen und neu versuchen';

  @override
  String get enterDarts => 'Bis zu drei Darts eingeben';

  @override
  String nLeft(int n) {
    return 'noch $n';
  }

  @override
  String routeFor(int score) {
    return 'Weg für $score';
  }

  @override
  String get saveRoute => 'Weg speichern';

  @override
  String get checkoutsThrown => 'Checkouts geworfen';

  @override
  String get accuracy => 'Trefferquote';

  @override
  String get activity => 'Aktivität';

  @override
  String get masteryMap => 'Meisterkarte';

  @override
  String masteredCount(int count) {
    return '$count gemeistert';
  }

  @override
  String get achievements => 'Erfolge';

  @override
  String get noDartsYet => 'Noch keine Darts geworfen';

  @override
  String get activityEmpty => 'Deine tägliche Aktivität erscheint hier.';

  @override
  String get unlockedCaps => 'FREIGESCHALTET';

  @override
  String get lockedCaps => 'GESPERRT';

  @override
  String get training => 'Training';

  @override
  String get timerPerCheckout => 'Timer pro Checkout';

  @override
  String get off => 'Aus';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String get roundLength => 'Rundenlänge';

  @override
  String get scoreRange => 'Score-Bereich';

  @override
  String get dartsNeeded => 'Benötigte Darts';

  @override
  String get dartsAll => 'Alle';

  @override
  String get dartsOneTwo => '1–2 Darts';

  @override
  String get dartsThree => '3 Darts';

  @override
  String get strictMode => 'Strenger Modus';

  @override
  String get strictModeSub =>
      'Nur der Profi-Weg zählt, nicht jedes gültige Finish';

  @override
  String get checkoutsPerDay => 'Checkouts pro Tag';

  @override
  String get feedback => 'Feedback';

  @override
  String get haptics => 'Haptik';

  @override
  String get hapticsSub =>
      'Vibration bei Tippen, Finishes und den letzten Sekunden';

  @override
  String get support => 'Unterstützen';

  @override
  String get buyCoffee => 'Spendier mir einen Kaffee';

  @override
  String get buyCoffeeSub => 'Unterstütze die Entwicklung dieser App';

  @override
  String get data => 'Daten';

  @override
  String get resetAll => 'Gesamten Fortschritt löschen';

  @override
  String get resetAllSub => 'Statistiken, Punkte, Serien und Erfolge';

  @override
  String get resetConfirmTitle => 'Gesamten Fortschritt löschen?';

  @override
  String get resetConfirmBody =>
      'Dies löscht dauerhaft deine Statistiken, den Checkout-Verlauf, Punkte, Serien und Erfolge. Eigene Wege bleiben erhalten.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get reset => 'Löschen';

  @override
  String get resetDone => 'Gesamter Fortschritt wurde gelöscht';

  @override
  String get rankCaps => 'RANG';

  @override
  String pointsCount(int count) {
    return '$count Punkte';
  }

  @override
  String get topRank => 'Höchster Rang erreicht';

  @override
  String ptsToNext(int points, String rank) {
    return '$points Pkt. bis $rank';
  }

  @override
  String dayCaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'TAGE',
      one: 'TAG',
    );
    return '$_temp0';
  }

  @override
  String get modSingle => 'Single';

  @override
  String get modDouble => 'Doppel';

  @override
  String get modTreble => 'Triple';

  @override
  String get undoLastDart => 'Letzten Dart rückgängig';

  @override
  String get outerCaps => 'AUSSEN';
}
