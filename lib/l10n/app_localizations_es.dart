// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Checkout Trainer';

  @override
  String get tabTrain => 'Entrenar';

  @override
  String get tabCheckouts => 'Cierres';

  @override
  String get tabProgress => 'Progreso';

  @override
  String get settings => 'Ajustes';

  @override
  String get back => 'Atrás';

  @override
  String get weekdayInitials => 'LMXJVSD';

  @override
  String timerEach(int seconds) {
    return '${seconds}s cada uno';
  }

  @override
  String get noTimer => 'sin tiempo';

  @override
  String quickRoundSubtitle(int count, String timer) {
    return '$count cierres · $timer';
  }

  @override
  String get weakSpotsEmpty => 'Repasa tus fallos';

  @override
  String weakSpotsCount(int count) {
    return '$count por mejorar';
  }

  @override
  String get endlessSubtitle => 'Busca una racha';

  @override
  String get coffeeFooter => '¿Te gusta la app? Invítame a un café';

  @override
  String get dailyGoal => 'Meta diaria';

  @override
  String get dailyGoalDone => 'Meta diaria cumplida';

  @override
  String dailyGoalProgress(int done, int goal) {
    return '$done de $goal cierres hoy';
  }

  @override
  String get startQuickRound => 'Empezar ronda rápida';

  @override
  String get quickRoundOverline => 'RONDA RÁPIDA';

  @override
  String get startTraining => 'Empezar';

  @override
  String get modeQuick => 'Ronda rápida';

  @override
  String get modeWeakSpots => 'Puntos débiles';

  @override
  String get modeEndless => 'Sin fin';

  @override
  String get resultCheckout => '¡Checkout!';

  @override
  String get resultOffRoute => 'No es la ruta pro';

  @override
  String get resultBust => 'Bust';

  @override
  String get resultTimeout => 'Se acabó el tiempo';

  @override
  String get resultRevealed => 'Revelado';

  @override
  String get masteryNew => 'Nuevo';

  @override
  String get masteryStruggling => 'Difícil';

  @override
  String get masteryLearning => 'Aprendiendo';

  @override
  String get masteryMastered => 'Dominado';

  @override
  String get endSession => 'Terminar sesión';

  @override
  String get showAnswer => 'Ver respuesta';

  @override
  String get checkoutCaps => 'CHECKOUT';

  @override
  String inARow(int count) {
    return '$count seguidos';
  }

  @override
  String dartN(int n) {
    return 'DARDO $n';
  }

  @override
  String get bustCaps => 'BUST';

  @override
  String get outCaps => 'FUERA';

  @override
  String leftCaps(int n) {
    return 'QUEDAN $n';
  }

  @override
  String get explainTextbook => 'De manual — esa es la ruta pro.';

  @override
  String get explainValidOther => 'Cierre válido. Los pros suelen tirar:';

  @override
  String get explainStrict =>
      'Cierre válido, pero el modo estricto pide la ruta pro:';

  @override
  String get whyLeaveOne => 'No puedes dejar 1.';

  @override
  String get whyOver => 'Te pasaste.';

  @override
  String get whyDouble => 'Debes cerrar en un doble.';

  @override
  String get whyThreeDarts => 'Tres dardos lanzados.';

  @override
  String explainBust(String reason) {
    return '$reason La ruta pro:';
  }

  @override
  String get explainTimeout => 'Se acabó el tiempo. La ruta pro:';

  @override
  String get explainRevealed => 'Esta es la ruta pro:';

  @override
  String get yourDarts => 'TUS DARDOS';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get nextCheckout => 'Siguiente cierre';

  @override
  String get achievementUnlocked => 'Logro desbloqueado';

  @override
  String get rankUp => 'Subes de rango';

  @override
  String get rankPub => 'Jugador de bar';

  @override
  String get rankClub => 'Jugador de club';

  @override
  String get rankCounty => 'Regional';

  @override
  String get rankPro => 'Pro';

  @override
  String get rankWorldChampion => 'Campeón del mundo';

  @override
  String get summaryEmpty => 'Ningún dardo lanzado';

  @override
  String get summaryPerfect => '¡Ronda perfecta!';

  @override
  String get summarySharp => 'Cierres certeros';

  @override
  String get summarySolid => 'Buen trabajo';

  @override
  String get summaryKeepAtIt => 'Sigue así';

  @override
  String get points => 'Puntos';

  @override
  String get avgFinish => 'Cierre medio';

  @override
  String get bestStreak => 'Mejor racha';

  @override
  String learnThese(int count) {
    return 'Aprende estos ($count)';
  }

  @override
  String get allCheckouts => 'Todos los cierres';

  @override
  String get done => 'Listo';

  @override
  String get playAgain => 'Otra vez';

  @override
  String correctOfTotal(int correct, int total) {
    return '$correct de $total';
  }

  @override
  String get achFirstCheckoutName => 'Primera sangre';

  @override
  String get achFirstCheckoutDesc => 'Completa tu primer cierre';

  @override
  String get achStreak10Name => 'En racha';

  @override
  String get achStreak10Desc => '10 aciertos seguidos';

  @override
  String get achStreak25Name => 'Imparable';

  @override
  String get achStreak25Desc => '25 aciertos seguidos';

  @override
  String get achDaily7Name => 'Guerrero semanal';

  @override
  String get achDaily7Desc => 'Entrena 7 días seguidos';

  @override
  String get achDaily30Name => 'Maestro del mes';

  @override
  String get achDaily30Desc => 'Entrena 30 días seguidos';

  @override
  String get achAccuracy90Name => 'Francotirador';

  @override
  String get achAccuracy90Desc => '90 % de acierto (mín. 50 intentos)';

  @override
  String get achMaster170Name => 'Big Fish';

  @override
  String get achMaster170Desc => 'Domina el 170 (80 %+ en 10+ intentos)';

  @override
  String get achSpeedDemonName => 'Relámpago';

  @override
  String get achSpeedDemonDesc => 'Acierta en menos de 3 segundos';

  @override
  String get achCenturyName => 'Centenario';

  @override
  String get achCenturyDesc => '100 cierres correctos en total';

  @override
  String get achHalfMillenniumName => 'Quinientos';

  @override
  String get achHalfMillenniumDesc => '500 cierres correctos en total';

  @override
  String get achAllCheckoutsName => 'Coleccionista';

  @override
  String get achAllCheckoutsDesc => 'Practica cada cierre al menos una vez';

  @override
  String get achNightOwlName => 'Búho nocturno';

  @override
  String get achNightOwlDesc => 'Entrena después de medianoche';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterTwoDart => '2 dardos';

  @override
  String get filterThreeDart => '3 dardos';

  @override
  String get filterWeak => 'Por mejorar';

  @override
  String get filterCustom => 'Propios';

  @override
  String finishesCount(int count) {
    return '$count cierres';
  }

  @override
  String get searchScore => 'Buscar una puntuación';

  @override
  String get emptyWeak =>
      'Nada que mejorar aún.\nJuega unas rondas y tus fallos aparecerán aquí.';

  @override
  String get emptyCustom =>
      'Sin rutas propias.\nToca un cierre para definir tu propia ruta.';

  @override
  String get emptySearch => 'No hay cierre para esa puntuación.';

  @override
  String get customCaps => 'PROPIA';

  @override
  String get yourRoute => 'TU RUTA';

  @override
  String get proRoute => 'RUTA PRO';

  @override
  String get defaultPrefix => 'Por defecto: ';

  @override
  String get attempts => 'Intentos';

  @override
  String get success => 'Acierto';

  @override
  String get avgTime => 'Tiempo medio';

  @override
  String get changeRoute => 'Cambiar ruta';

  @override
  String get resetToDefault => 'Restablecer';

  @override
  String get validCheckout => 'Cierre válido';

  @override
  String get mustFinishDouble => 'Debe cerrar en un doble';

  @override
  String get bustUndo => 'Bust — deshaz e inténtalo de nuevo';

  @override
  String get enterDarts => 'Introduce hasta tres dardos';

  @override
  String nLeft(int n) {
    return 'quedan $n';
  }

  @override
  String routeFor(int score) {
    return 'Ruta para $score';
  }

  @override
  String get saveRoute => 'Guardar ruta';

  @override
  String get checkoutsThrown => 'Cierres lanzados';

  @override
  String get accuracy => 'Acierto';

  @override
  String get activity => 'Actividad';

  @override
  String get masteryMap => 'Mapa de dominio';

  @override
  String masteredCount(int count) {
    return '$count dominados';
  }

  @override
  String get achievements => 'Logros';

  @override
  String get noDartsYet => 'Aún no has lanzado dardos';

  @override
  String get activityEmpty => 'Tu actividad diaria aparecerá aquí.';

  @override
  String get unlockedCaps => 'DESBLOQUEADO';

  @override
  String get lockedCaps => 'BLOQUEADO';

  @override
  String get training => 'Entrenamiento';

  @override
  String get timerPerCheckout => 'Tiempo por cierre';

  @override
  String get off => 'No';

  @override
  String secondsShort(int n) {
    return '${n}s';
  }

  @override
  String get roundLength => 'Duración de ronda';

  @override
  String get scoreRange => 'Rango de puntuación';

  @override
  String get dartsNeeded => 'Dardos necesarios';

  @override
  String get dartsAll => 'Todos';

  @override
  String get dartsOneTwo => '1–2 dardos';

  @override
  String get dartsThree => '3 dardos';

  @override
  String get strictMode => 'Modo estricto';

  @override
  String get strictModeSub =>
      'Solo cuenta la ruta pro, no cualquier cierre válido';

  @override
  String get checkoutsPerDay => 'Cierres por día';

  @override
  String get feedback => 'Respuesta';

  @override
  String get haptics => 'Vibración';

  @override
  String get hapticsSub =>
      'Vibrar al tocar, al cerrar y en los últimos segundos';

  @override
  String get support => 'Apoyo';

  @override
  String get buyCoffee => 'Invítame a un café';

  @override
  String get buyCoffeeSub => 'Apoya el desarrollo de esta app';

  @override
  String get data => 'Datos';

  @override
  String get resetAll => 'Borrar todo el progreso';

  @override
  String get resetAllSub => 'Estadísticas, puntos, rachas y logros';

  @override
  String get resetConfirmTitle => '¿Borrar todo el progreso?';

  @override
  String get resetConfirmBody =>
      'Esto elimina para siempre tus estadísticas, historial, puntos, rachas y logros. Las rutas propias se conservan.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get reset => 'Borrar';

  @override
  String get resetDone => 'Se ha borrado todo el progreso';

  @override
  String get rankCaps => 'RANGO';

  @override
  String pointsCount(int count) {
    return '$count puntos';
  }

  @override
  String get topRank => 'Rango máximo alcanzado';

  @override
  String ptsToNext(int points, String rank) {
    return '$points pts para $rank';
  }

  @override
  String dayCaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'DÍAS',
      one: 'DÍA',
    );
    return '$_temp0';
  }

  @override
  String get modSingle => 'Simple';

  @override
  String get modDouble => 'Doble';

  @override
  String get modTreble => 'Triple';

  @override
  String get undoLastDart => 'Deshacer último dardo';

  @override
  String get outerCaps => 'EXTERIOR';
}
