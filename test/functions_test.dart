import 'package:dart_basics_romanyuk/bin/task2_functions.dart' as functions;
import 'package:test/test.dart';

void main() {
  group('Basic functions', () {
    test('calculates sums and averages', () {
      expect(functions.calculateSum(7, 5), 12);
      expect(functions.calculateAverage([4, 8, 12]), 8);
    });

    test('rejects an empty list when calculating an average', () {
      expect(
        () => functions.calculateAverage([]),
        throwsArgumentError,
      );
    });

    test('formats names and counts words and characters', () {
      expect(
        functions.formatName('Taras', 'Romanyuk', middleName: 'Ivanovych'),
        'Taras Ivanovych Romanyuk',
      );
      expect(
        functions.formatName('Taras', 'Romanyuk', uppercase: true),
        'TARAS ROMANYUK',
      );
      expect(
        functions.analyzeText('Dart functions are useful'),
        {'words': 4, 'characters': 25},
      );
    });
  });

  group('Recursive functions', () {
    test('calculates Fibonacci numbers and factorials', () {
      expect(functions.fibonacci(7), 13);
      expect(functions.factorial(5), 120);
      expect(functions.factorial(0), 1);
    });

    test('rejects negative recursive inputs', () {
      expect(() => functions.fibonacci(-1), throwsArgumentError);
      expect(() => functions.factorial(-1), throwsArgumentError);
    });
  });
}
