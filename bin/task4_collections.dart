import 'package:dart_basics_romanyuk/models/course.dart';
import 'package:dart_basics_romanyuk/models/student.dart';
import 'package:dart_basics_romanyuk/models/university.dart';
import 'package:dart_basics_romanyuk/utils/data_processor.dart';

void main() {
  print('=== Dart Collections & Data Processing Demo ===');
  demonstrateLists();
  demonstrateSets();
  demonstrateMaps();
  demonstrateAdvancedOperations();
}

void demonstrateLists() {
  print('\n-- Lists --');
  const numbers = [9, 2, 7, 4, 6, 3];
  final evens = DataProcessor.filterEvenNumbers(numbers);
  final doubled = numbers.map((number) => number * 2).toList();
  final greaterThanFour = numbers.where((number) => number > 4).toList();
  final total = numbers.fold<int>(0, (sum, number) => sum + number);
  final product = numbers.reduce((result, number) => result * number);
  final sortedStudents = DataProcessor.sortStudentsByGPA(_sampleStudents());

  print('Even numbers: $evens');
  print('Doubled with map: $doubled');
  print('Values greater than 4: $greaterThanFour');
  print('Sum with fold: $total; product with reduce: $product');
  print('Students sorted by GPA: ${sortedStudents.map((s) => s.fullName)}');
}

void demonstrateSets() {
  print('\n-- Sets --');
  final mobileTopics = {'Dart', 'Flutter', 'Testing'};
  final backendTopics = {'Dart', 'Databases', 'Testing'};
  final students = _sampleStudents();

  print('Union: ${mobileTopics.union(backendTopics)}');
  print('Intersection: ${mobileTopics.intersection(backendTopics)}');
  print(
    'Courses shared by all students: '
    '${DataProcessor.findCommonCourses(students)}',
  );
}

void demonstrateMaps() {
  print('\n-- Maps --');
  final students = _sampleStudents();
  final wordCounts = DataProcessor.countWords(
    'Dart collections make data work simple',
  );
  final studentsByBirthYear = DataProcessor.groupStudentsByYear(students);
  final averageGrades = DataProcessor.calculateAverageGradesByCourse(students);

  print('Word counts: $wordCounts');
  print(
    'Students grouped by birth year: '
    '${studentsByBirthYear.map((year, group) => MapEntry(year, group.length))}',
  );
  print('Average grades by course: $averageGrades');
}

void demonstrateAdvancedOperations() {
  print('\n-- Advanced operations --');
  final students = _sampleStudents();
  final university = University(
    name: 'Dart University',
    students: students,
    courses: [
      Course(
        id: 'DART101',
        name: 'Dart Fundamentals',
        description: 'Language basics',
        credits: 4,
        instructor: 'Olena Koval',
      ),
      Course(
        id: 'FLUTTER101',
        name: 'Flutter Basics',
        description: 'Building user interfaces',
        credits: 3,
        instructor: 'Olena Koval',
      ),
    ],
  );

  for (final section in DataProcessor.generateReport(university)) {
    print(section);
  }
}

List<Student> _sampleStudents() => [
  Student(
    id: 'S101',
    firstName: 'Taras',
    lastName: 'Romanyuk',
    birthDate: DateTime(2004, 3, 12),
    enrolledCourses: ['DART101', 'FLUTTER101'],
    grades: {'DART101': 92, 'FLUTTER101': 87},
  ),
  Student(
    id: 'S102',
    firstName: 'Olena',
    lastName: 'Koval',
    birthDate: DateTime(2003, 7, 8),
    enrolledCourses: ['DART101'],
    grades: {'DART101': 84},
  ),
  Student(
    id: 'S103',
    firstName: 'Maksym',
    lastName: 'Melnyk',
    birthDate: DateTime(2004, 11, 2),
    enrolledCourses: ['DART101', 'FLUTTER101'],
    grades: {'DART101': 78, 'FLUTTER101': 95},
  ),
];
