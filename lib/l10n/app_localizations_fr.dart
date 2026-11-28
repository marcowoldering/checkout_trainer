// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Checkout Trainer';

  @override
  String get tabTrain => 'Entraîner';

  @override
  String get tabCheckouts => 'Finitions';

  @override
  String get tabProgress => 'Progrès';

  @override
  String get settings => 'Réglages';

  @override
  String get back => 'Retour';

  @override
  String get weekdayInitials => 'LMMJVSD';

  @override
  String timerEach(int seconds) {
    return '${seconds}s chacun';
  }

  @override
  String get noTimer => 'sans chrono';

  @override
  String quickRoundSubtitle(int count, String timer) {
    return '$count finitions · $timer';
  }

  @override
  String get weakSpotsEmpty => 'Travaille tes ratés';

  @override
  String weakSpotsCount(int count) {
    return '$count à corriger';
  }

  @override
  String get endlessSubtitle => 'Enchaîne une série';

  @override
  String get coffeeFooter => 'Tu aimes l\'app ? Offre-moi un café';

  @override
  String get dailyGoal => 'Objectif du jour';

  @override
  String get dailyGoalDone => 'Objectif du jour atteint';

  @override
  String dailyGoalProgress(int done, int goal) {
    return '$done sur $goal finitions aujourd\'hui';
  }

  @override
  String get startQuickRound => 'Lancer une partie rapide';

  @override
  String get quickRoundOverline => 'PARTIE RAPIDE';

  @override
  String get startTraining => 'Commencer';

  @override
  String get modeQuick => 'Partie rapide';

  @override
  String get modeWeakSpots => 'Points faibles';

  @override
  String get modeEndless => 'Sans fin';

  @override
  String get resultCheckout => 'Checkout !';

  @override
  String get resultOffRoute => 'Pas la route pro';

  @override
  String get resultBust => 'Bust';

  @override
  String get resultTimeout => 'Temps écoulé';

  @override
  String get resultRevealed => 'Révélé';

  @override
  String get masteryNew => 'Nouveau';

  @override
  String get masteryStruggling => 'Difficile';

  @override
  String get masteryLearning => 'En cours';

  @override
  String get masteryMastered => 'Maîtrisé';

  @override
  String get endSession => 'Terminer la session';

  @override
  String get showAnswer => 'Voir la réponse';

  @override
  String get checkoutCaps => 'CHECKOUT';

  @override
  String inARow(int count) {
    return '$count d\'affilée';
  }

  @override
  String dartN(int n) {
    return 'FLÉCHETTE $n';
  }

  @override
  String get bustCaps => 'BUST';

  @override
  String get outCaps => 'FINI';

  @override
  String leftCaps(int n) {
    return 'RESTE $n';
  }

  @override
  String get explainTextbook => 'Parfait — c\'est la route des pros.';

  @override
  String get explainValidOther => 'Finition valide. Les pros jouent plutôt :';

  @override
  String get explainStrict =>
      'Finition valide, mais le mode strict exige la route pro :';

  @override
  String get whyLeaveOne => 'Tu ne peux pas laisser 1.';

  @override
  String get whyOver => 'Tu as dépassé.';

  @override
  String get whyDouble => 'Tu dois finir sur un double.';

  @override
  String get whyThreeDarts => 'Trois fléchettes lancées.';

  @override
  String explainBust(String reason) {
    return '$reason La route pro :';
  }

  @override
  String get explainTimeout => 'Temps écoulé. La route pro :';

  @override
  String get explainRevealed => 'Voici la route pro :';

  @override
  String get yourDarts => 'TES FLÉCHETTES';

  @override
  String get seeResults => 'Voir les résultats';

  @override
  String get nextCheckout => 'Finition suivante';

  @override
  String get achievementUnlocked => 'Succès débloqué';

  @override
  String get rankUp => 'Promotion';

  @override
  String get rankPub => 'Joueur de bar';

  @override
  String get rankClub => 'Joueur de club';

  @override
  String get rankCounty => 'Régional';

  @override
  String get rankPro => 'Pro';

  @override
  String get rankWorldChampion => 'Champion du monde';

  @override
  String get summaryEmpty => 'Aucune fléchette lancée';

  @override
  String get summaryPerfect => 'Partie parfaite !';

  @override
  String get summarySharp => 'Finitions précises';

  @override
  String get summarySolid => 'Du bon travail';

  @override
  String get summaryKeepAtIt => 'Continue comme ça';

  @override
  String get points => 'Points';

  @override
  String get avgFinish => 'Finition moy.';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String learnThese(int count) {
    return 'À apprendre ($count)';
  }

  @override
  String get allCheckouts => 'Toutes les finitions';

  @override
  String get done => 'Terminé';

  @override
  String get playAgain => 'Rejouer';

  @override
  String correctOfTotal(int correct, int total) {
    return '$correct sur $total';
  }

  @override
  String get achFirstCheckoutName => 'Premier sang';

  @override
  String get achFirstCheckoutDesc => 'Réussis ta première finition';

  @override
  String get achStreak10Name => 'En feu';

  @override
  String get achStreak10Desc => '10 bonnes réponses d\'affilée';

  @override
  String get achStreak25Name => 'Inarrêtable';

  @override
  String get achStreak25Desc => '25 bonnes réponses d\'affilée';

  @override
  String get achDaily7Name => 'Guerrier de la semaine';

  @override
  String get achDaily7Desc => 'S\'entraîner 7 jours de suite';

  @override
  String get achDaily30Name => 'Maître du mois';

  @override
  String get achDaily30Desc => 'S\'entraîner 30 jours de suite';

  @override
  String get achAccuracy90Name => 'Tireur d\'élite';

  @override
  String get achAccuracy90Desc => '90 % de réussite (min. 50 essais)';

  @override
  String get achMaster170Name => 'Big Fish';

  @override
  String get achMaster170Desc => 'Maîtrise le 170 (80 %+ sur 10+ essais)';

  @override
  String get achSpeedDemonName => 'Éclair';

  @override
  String get achSpeedDemonDesc => 'Bonne réponse en moins de 3 secondes';

  @override
  String get achCenturyName => 'Centurion';

  @override
  String get achCenturyDesc => '100 finitions réussies au total';

  @override
  String get achHalfMillenniumName => 'Cinq cents';

  @override
  String get achHalfMillenniumDesc => '500 finitions réussies au total';

  @override
  String get achAllCheckoutsName => 'Collectionneur';

  @override
  String get achAllCheckoutsDesc =>
      'Travaille chaque finition au moins une fois';

  @override
  String get achNightOwlName => 'Oiseau de nuit';

  @override
  String get achNightOwlDesc => 'S\'entraîner après minuit';

  @override
  String get filterAll => 'Toutes';

  @override
  String get filterTwoDart => '2 fléchettes';

  @override
  String get filterThreeDart => '3 fléchettes';

  @override
  String get filterWeak => 'À travailler';

  @override
  String get filterCustom => 'Perso';

  @override
  String finishesCount(int count) {
    return '$count finitions';
  }

  @override
  String get searchScore => 'Chercher un score';

  @override
  String get emptyWeak =>
      'Rien à corriger pour l\'instant.\nJoue quelques parties et tes ratés apparaîtront ici.';

  @override
  String get emptyCustom =>
      'Aucune route perso.\nTouche une finition pour définir ta propre route.';

  @override
  String get emptySearch => 'Aucune finition pour ce score.';

  @override
  String get customCaps => 'PERSO';

  @override
  String get yourRoute => 'TA ROUTE';

  @override
  String get proRoute => 'ROUTE PRO';

  @override
  String get defaultPrefix => 'Par défaut : ';

  @override
  String get attempts => 'Essais';

  @override
  String get success => 'Réussite';

  @override
  String get avgTime => 'Temps moy.';

  @override
  String get changeRoute => 'Modifier la route';

  @override
  String get resetToDefault => 'Revenir par défaut';

  @override
  String get validCheckout => 'Finition valide';

  @override
  String get mustFinishDouble => 'Doit finir sur un double';

  @override
  String get bustUndo => 'Bust — annule et réessaie';

  @override
  String get enterDarts => 'Saisis jusqu\'à trois fléchettes';

  @override
  String nLeft(int n) {
    return 'reste $n';
  }

  @override
  String routeFor(int score) {
    return 'Route pour $score';
  }

  @override
  String get saveRoute => 'Enregistrer la route';

  @override
  String get checkoutsThrown => 'Finitions jouées';

  @override
  String get accuracy => 'Réussite';

  @override
  String get activity => 'Activité';

  @override
  String get masteryMap => 'Carte de maîtrise';

  @override
  String masteredCount(int count) {
    return '$count maîtrisées';
  }

  @override
  String get achievements => 'Succès';

  @override
  String get noDartsYet => 'Aucune fléchette lancée';

  @override
  String get activityEmpty => 'Ton activité quotidienne apparaîtra ici.';

  @override
  String get unlockedCaps => 'DÉBLOQUÉ';

  @override
  String get lockedCaps => 'VERROUILLÉ';

  @override
  String get training => 'Entraînement';

  @override
  String get timerPerCheckout => 'Chrono par finition';

  @override
  String get off => 'Off';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String get roundLength => 'Longueur de partie';

  @override
  String get scoreRange => 'Plage de scores';

  @override
  String get dartsNeeded => 'Fléchettes requises';

  @override
  String get dartsAll => 'Toutes';

  @override
  String get dartsOneTwo => '1–2';

  @override
  String get dartsThree => '3';

  @override
  String get strictMode => 'Mode strict';

  @override
  String get strictModeSub =>
      'Seule la route pro compte, pas n\'importe quelle finition';

  @override
  String get checkoutsPerDay => 'Finitions par jour';

  @override
  String get feedback => 'Retour';

  @override
  String get haptics => 'Vibrations';

  @override
  String get hapticsSub =>
      'Vibrer aux touches, aux finitions et aux dernières secondes';

  @override
  String get support => 'Soutien';

  @override
  String get buyCoffee => 'Offre-moi un café';

  @override
  String get buyCoffeeSub => 'Soutiens le développement de cette app';

  @override
  String get data => 'Données';

  @override
  String get resetAll => 'Réinitialiser la progression';

  @override
  String get resetAllSub => 'Statistiques, points, séries et succès';

  @override
  String get resetConfirmTitle => 'Réinitialiser la progression ?';

  @override
  String get resetConfirmBody =>
      'Cela supprime définitivement tes statistiques, l\'historique, les points, séries et succès. Les routes perso sont conservées.';

  @override
  String get cancel => 'Annuler';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get resetDone => 'Toute la progression a été réinitialisée';

  @override
  String get rankCaps => 'RANG';

  @override
  String pointsCount(int count) {
    return '$count points';
  }

  @override
  String get topRank => 'Rang maximal atteint';

  @override
  String ptsToNext(int points, String rank) {
    return '$points pts avant $rank';
  }

  @override
  String dayCaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'JOURS',
      one: 'JOUR',
    );
    return '$_temp0';
  }

  @override
  String get modSingle => 'Simple';

  @override
  String get modDouble => 'Double';

  @override
  String get modTreble => 'Triple';

  @override
  String get undoLastDart => 'Annuler la dernière fléchette';

  @override
  String get outerCaps => 'EXTÉRIEUR';
}
