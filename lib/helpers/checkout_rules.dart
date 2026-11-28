/// Darts rules for a double-out checkout.
///
/// Notation: `20` single, `D20` double, `T20` treble, `25` outer bull,
/// `Bull` inner bull (counts as a double, 50).
class CheckoutRules {
  CheckoutRules._();

  static const int maxDarts = 3;

  /// Scores that cannot be checked out in three darts.
  static const Set<int> bogeyNumbers = {169, 168, 166, 165, 163, 162, 159};

  static int dartValue(String dart) {
    final d = dart.trim().toUpperCase();
    if (d.isEmpty) return 0;
    if (d == 'BULL' || d == 'DB' || d == '50') return 50;
    if (d == '25' || d == 'SB') return 25;
    final multiplier = d.startsWith('D')
        ? 2
        : d.startsWith('T')
            ? 3
            : 1;
    final number = int.tryParse(multiplier == 1 ? d : d.substring(1));
    if (number == null || number < 1 || number > 20) return 0;
    return number * multiplier;
  }

  static int total(List<String> darts) => darts.fold(0, (sum, d) => sum + dartValue(d));

  static bool isValidDart(String dart) {
    final d = dart.trim().toUpperCase();
    if (d == 'BULL' || d == '25') return true;
    final body = (d.startsWith('D') || d.startsWith('T')) ? d.substring(1) : d;
    final n = int.tryParse(body);
    return n != null && n >= 1 && n <= 20 && body == n.toString();
  }

  static bool isDouble(String dart) {
    final d = dart.trim().toUpperCase();
    return d == 'BULL' || (d.startsWith('D') && isValidDart(d));
  }

  static bool isTreble(String dart) {
    final d = dart.trim().toUpperCase();
    return d.startsWith('T') && isValidDart(d);
  }

  /// A remaining score that one dart at a double can finish.
  static bool isOneDartFinish(int remaining) =>
      remaining == 50 || (remaining >= 2 && remaining <= 40 && remaining.isEven);

  static bool isCheckoutPossible(int score) => score >= 2 && score <= 170 && !bogeyNumbers.contains(score);

  /// Evaluates a (partial) sequence against a target score.
  static ThrowState evaluate(int target, List<String> darts) {
    var remaining = target;
    for (var i = 0; i < darts.length; i++) {
      remaining -= dartValue(darts[i]);
      if (remaining < 0 || remaining == 1) return ThrowState.bust;
      if (remaining == 0) {
        if (!isDouble(darts[i])) return ThrowState.bust;
        return i == darts.length - 1 ? ThrowState.finished : ThrowState.bust;
      }
    }
    if (darts.length >= maxDarts) return ThrowState.bust;
    return ThrowState.inProgress;
  }

  /// True when [darts] is a legal checkout of [target]: at most three darts,
  /// no bust along the way and the last dart is a double (or bull).
  static bool isValidCheckout(int target, List<String> darts) =>
      darts.isNotEmpty && darts.length <= maxDarts && evaluate(target, darts) == ThrowState.finished;

  static bool sameRoute(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].toUpperCase() != b[i].toUpperCase()) return false;
    }
    return true;
  }
}

enum ThrowState { inProgress, finished, bust }
