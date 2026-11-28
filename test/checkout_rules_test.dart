import 'package:checout_trainer/helpers/checkout_rules.dart';
import 'package:checout_trainer/helpers/darts_checkouts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('dartValue', () {
    test('parses notation', () {
      expect(CheckoutRules.dartValue('20'), 20);
      expect(CheckoutRules.dartValue('D16'), 32);
      expect(CheckoutRules.dartValue('T19'), 57);
      expect(CheckoutRules.dartValue('Bull'), 50);
      expect(CheckoutRules.dartValue('25'), 25);
      expect(CheckoutRules.dartValue('T25'), 0);
      expect(CheckoutRules.dartValue('x'), 0);
    });
  });

  group('isValidCheckout', () {
    test('accepts standard routes', () {
      expect(CheckoutRules.isValidCheckout(170, ['T20', 'T20', 'Bull']), isTrue);
      expect(CheckoutRules.isValidCheckout(32, ['D16']), isTrue);
      expect(CheckoutRules.isValidCheckout(100, ['T20', 'D20']), isTrue);
    });

    test('accepts alternative valid routes', () {
      expect(CheckoutRules.isValidCheckout(100, ['20', 'T16', 'D16']), isTrue);
    });

    test('rejects finishing on a single or treble', () {
      expect(CheckoutRules.isValidCheckout(100, ['T20', '20', '20']), isFalse);
      expect(CheckoutRules.isValidCheckout(60, ['T20']), isFalse);
    });

    test('rejects busts and leaving 1', () {
      expect(CheckoutRules.isValidCheckout(40, ['T20']), isFalse);
      expect(CheckoutRules.isValidCheckout(41, ['20', '20', 'D1']), isFalse);
      expect(CheckoutRules.evaluate(41, ['20', '20']), ThrowState.bust);
    });

    test('rejects darts after finishing', () {
      expect(CheckoutRules.isValidCheckout(32, ['D16', '1']), isFalse);
    });
  });

  group('evaluate', () {
    test('tracks in-progress state', () {
      expect(CheckoutRules.evaluate(170, ['T20']), ThrowState.inProgress);
      expect(CheckoutRules.evaluate(170, ['T20', 'T20', 'T20']), ThrowState.bust);
    });
  });

  test('all built-in checkouts are valid', () {
    DartCheckouts.checkouts.forEach((score, route) {
      expect(CheckoutRules.isValidCheckout(score, route), isTrue, reason: '$score: $route');
    });
  });

  test('every possible score has a checkout', () {
    for (var s = 2; s <= 170; s++) {
      if (!CheckoutRules.isCheckoutPossible(s)) continue;
      expect(DartCheckouts.checkouts.containsKey(s), isTrue, reason: '$s');
    }
  });
}
