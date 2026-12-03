import 'package:flutter_test/flutter_test.dart';
import 'package:warmup3_form/validators.dart';

void main() {
  group('Name validation', () {
    test('Empty name is invalid', () {
      expect(validateName(''), 'Please enter your name');
    });

    test('Short name is invalid', () {
      expect(validateName('A'), 'Name must contain at least 2 characters');
    });

    test('Valid name returns null', () {
      expect(validateName('Amina'), isNull);
    });
  });

  group('Email validation', () {
    test('Empty email is invalid', () {
      expect(validateEmail(''), 'Please enter your email');
    });

    test('Incorrect email is invalid', () {
      expect(validateEmail('amina123'), 'Please enter a valid email');
    });

    test('Valid email returns null', () {
      expect(validateEmail('amina@example.com'), isNull);
    });
  });
}
