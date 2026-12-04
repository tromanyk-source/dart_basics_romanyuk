void main() {
  print('=== Dart Variables & Types Demo ===');
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}

void demonstrateNumbers() {
  print('\n-- Numbers --');
  int studentsCount = 24;
  double tuitionFee = 1250.50;
  num temperature = 18;
  temperature += 0.5;

  print('int: $studentsCount students');
  print('double: \$${tuitionFee.toStringAsFixed(2)}');
  print('num after addition: $temperature');
  print('Addition: ${7 + 3}; division: ${7 / 2}');
  print('int to double: ${studentsCount.toDouble()}');
  print('String to int: ${int.parse('42')}');
  print('String to double: ${double.parse('3.14')}');
  print('double to int: ${tuitionFee.toInt()}');
}

void demonstrateStrings() {
  print('\n-- Strings --');
  const firstName = 'Taras';
  const lastName = 'Romanyuk';
  const introduction =
      '''
Hello, $firstName $lastName!
This is a multiline Dart string.
''';
  const escapedText = 'First line\nSecond line\t(tab)';

  print(introduction.trim());
  print(escapedText);
  print('Uppercase: ${firstName.toUpperCase()}');
  print('Trimmed: "${'  Dart basics  '.trim()}"');
  print('Replace: ${'Dart is fun'.replaceAll('fun', 'useful')}');
  print('Words: ${'Dart,types,strings'.split(',')}');
}

void demonstrateBooleans() {
  print('\n-- Booleans --');
  const hasStudentCard = true;
  const tuitionPaid = false;
  final canEnter = canEnterCampus(hasStudentCard, tuitionPaid);

  print(
    'Student card AND tuition paid: '
    '${canEnterCampus(hasStudentCard, tuitionPaid)}',
  );
  print(
    'At least one condition is true: '
    '${hasCardOrTuition(hasStudentCard, tuitionPaid)}',
  );
  print('8 > 5: ${8 > 5}; 4 == 4: ${4 == 4}');
  print('Entry result: ${canEnter ? 'allowed' : 'denied'}');
}

void demonstrateCollections() {
  print('\n-- Collections --');
  final List<String> subjects = ['Dart', 'Algorithms', 'Databases'];
  subjects.add('Mobile development');
  subjects.remove('Databases');

  final uniqueTags = <String>{'Dart', 'Flutter'};
  uniqueTags.add('Dart');
  uniqueTags.add('Testing');

  final grades = <String, int>{'Dart': 95, 'Algorithms': 82};
  grades['Databases'] = 88;

  print('List after add/remove: $subjects');
  print('Set removes duplicates: $uniqueTags');
  print('Map keys: ${grades.keys.toList()}');
  print(
    'Map entries: ${grades.entries.map((entry) => '${entry.key}: ${entry.value}').join(', ')}',
  );
}

void demonstrateNullSafety() {
  print('\n-- Null safety --');
  String? optionalMiddleName;
  print('Fallback with ?? : ${optionalMiddleName ?? '(not provided)'}');
  optionalMiddleName ??= 'Ivanovych';
  print('Value after ??= : $optionalMiddleName');

  late final String studentStatus;
  studentStatus = 'active';
  print('late value initialized before use: $studentStatus');
  print(describeStudent(name: 'Taras', course: 'Dart'));
}

String describeStudent({required String name, required String course}) =>
    '$name studies $course.';

bool canEnterCampus(bool hasStudentCard, bool tuitionPaid) =>
    hasStudentCard && tuitionPaid;

bool hasCardOrTuition(bool hasStudentCard, bool tuitionPaid) =>
    hasStudentCard || tuitionPaid;
