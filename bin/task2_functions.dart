void main() {
  print('=== Dart Functions Demo ===');
  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
}

void testBasicFunctions() {
  const numbers = <num>[4, 8, 12, 16];
  print('\n-- Basic functions --');
  print('Sum: ${calculateSum(7, 5)}');
  print('Average: ${calculateAverage(numbers)}');
  print('Name: ${formatName('Taras', 'Romanyuk', middleName: 'Ivanovych')}');
  print(
    'Uppercase name: '
    '${formatName('Taras', 'Romanyuk', uppercase: true)}',
  );

  final textReport = analyzeText('Dart functions are useful');
  print(
    'Text analysis: ${textReport['words']} words, '
    '${textReport['characters']} characters',
  );
}

void testAdvancedFunctions() {
  print('\n-- Recursive functions --');
  print('Fibonacci sequence: ${List<int>.generate(8, fibonacci)}');
  print('Factorial of 5: ${factorial(5)}');
}

void testFunctionalProgramming() {
  print('\n-- Functional programming and closures --');
  const numbers = [1, 2, 3, 4, 5];
  final doubled = numbers.map((number) => number * 2).toList();
  final evenNumbers = numbers.where((number) => number.isEven).toList();
  final total = numbers.fold(0, (sum, number) => sum + number);

  print('Doubled with map: $doubled');
  print('Even numbers with where: $evenNumbers');
  print('Total with fold: $total');

  final counter = createCounter();
  print('Closure counter: ${counter()}, ${counter()}, ${counter()}');
}

int calculateSum(int a, int b) => a + b;

double calculateAverage(List<num> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError.value(numbers, 'numbers', 'Must not be empty.');
  }

  final total = numbers.fold<double>(
    0,
    (sum, number) => sum + number.toDouble(),
  );
  return total / numbers.length;
}

String formatName(
  String firstName,
  String lastName, {
  String? middleName,
  bool uppercase = false,
}) {
  final parts = [
    firstName.trim(),
    if (middleName != null && middleName.trim().isNotEmpty) middleName.trim(),
    lastName.trim(),
  ];
  final name = parts.join(' ');
  return uppercase ? name.toUpperCase() : name;
}

Map<String, int> analyzeText(String text) {
  final trimmedText = text.trim();
  final words = trimmedText.isEmpty
      ? <String>[]
      : trimmedText.split(RegExp(r'\s+'));

  return {
    'words': words.length,
    'characters': text.length,
  };
}

int fibonacci(int n) {
  if (n < 0) {
    throw ArgumentError.value(n, 'n', 'Must not be negative.');
  }
  if (n < 2) {
    return n;
  }

  return fibonacci(n - 1) + fibonacci(n - 2);
}

int factorial(int n) {
  if (n < 0) {
    throw ArgumentError.value(n, 'n', 'Must not be negative.');
  }
  if (n < 2) {
    return 1;
  }

  return n * factorial(n - 1);
}

int Function() createCounter() {
  var count = 0;
  return () => ++count;
}
