import '../models/student.dart';
import '../models/university.dart';
import 'csv_parser.dart';

class DataProcessor {
  static List<Student> parseStudentsCsv(String content) {
    final rows = CsvParser.parse(content);
    if (rows.isEmpty) {
      throw const FormatException('CSV file must contain a header row.');
    }

    final headers = rows.first
        .map((header) => header.trim().toLowerCase())
        .toList();
    if (headers.toSet().length != headers.length) {
      throw const FormatException('CSV header contains duplicate columns.');
    }

    const requiredHeaders = {
      'id',
      'firstname',
      'lastname',
      'birthdate',
      'enrolledcourses',
      'grades',
    };
    final missingHeaders = requiredHeaders.difference(headers.toSet());
    if (missingHeaders.isNotEmpty) {
      throw FormatException(
        'CSV is missing required columns: ${missingHeaders.join(', ')}.',
      );
    }

    final students = <Student>[];
    for (var rowIndex = 1; rowIndex < rows.length; rowIndex++) {
      final row = rows[rowIndex];
      if (row.every((value) => value.trim().isEmpty)) {
        continue;
      }
      if (row.length != headers.length) {
        throw FormatException(
          'CSV row ${rowIndex + 1} has ${row.length} values; '
          '${headers.length} were expected.',
        );
      }

      final values = <String, String>{
        for (var column = 0; column < headers.length; column++)
          headers[column]: row[column].trim(),
      };
      final id = values['id']!;
      final courses = _parseCourseIds(values['enrolledcourses']!);

      students.add(
        Student(
          id: id,
          firstName: values['firstname']!,
          lastName: values['lastname']!,
          birthDate: DateTime.parse(values['birthdate']!),
          enrolledCourses: courses,
          grades: _parseGrades(values['grades']!),
        ),
      );
    }
    return students;
  }

  static List<int> filterEvenNumbers(List<int> numbers) =>
      numbers.where((number) => number.isEven).toList();

  static Map<String, int> countWords(String text) {
    final words = text
        .toLowerCase()
        .split(RegExp(r'[\s,.;:!?]+'))
        .where((word) => word.isNotEmpty);
    final counts = <String, int>{};

    for (final word in words) {
      counts[word] = (counts[word] ?? 0) + 1;
    }
    return counts;
  }

  static List<Student> sortStudentsByGPA(List<Student> students) {
    final sortedStudents = List<Student>.of(students);
    sortedStudents.sort((left, right) => right.gpa.compareTo(left.gpa));
    return sortedStudents;
  }

  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) {
      return {};
    }

    final commonCourses = students.first.enrolledCourses.toSet();
    for (final student in students.skip(1)) {
      commonCourses.retainAll(student.enrolledCourses);
    }
    return commonCourses;
  }

  static Map<int, List<Student>> groupStudentsByYear(
    List<Student> students,
  ) {
    // Student has no enrollment year, so group by birth year.
    final groups = <int, List<Student>>{};
    for (final student in students) {
      groups.putIfAbsent(student.birthDate.year, () => []).add(student);
    }
    return groups;
  }

  static Map<String, double> calculateAverageGradesByCourse(
    List<Student> students,
  ) {
    final totals = <String, double>{};
    final counts = <String, int>{};

    for (final student in students) {
      student.grades.forEach((courseId, grade) {
        totals[courseId] = (totals[courseId] ?? 0) + grade;
        counts[courseId] = (counts[courseId] ?? 0) + 1;
      });
    }

    return totals.map(
      (courseId, total) => MapEntry(courseId, total / counts[courseId]!),
    );
  }

  static List<Map<String, Object?>> generateReport(University university) {
    final sortedStudents = sortStudentsByGPA(university.students);

    return [
      {
        'section': 'university',
        'name': university.name,
        'statistics': university.generateStatistics(),
      },
      {
        'section': 'studentsByGpa',
        'students': sortedStudents
            .map(
              (student) => {
                'id': student.id,
                'name': student.fullName,
                'gpa': student.gpa,
              },
            )
            .toList(),
      },
      {
        'section': 'averageGradesByCourse',
        'grades': calculateAverageGradesByCourse(university.students),
      },
      {
        'section': 'commonCourses',
        'courses': findCommonCourses(university.students).toList(),
      },
    ];
  }

  static List<String> _parseCourseIds(String value) => value
      .split(';')
      .map((courseId) => courseId.trim())
      .where((courseId) => courseId.isNotEmpty)
      .toList();

  static Map<String, double> _parseGrades(String value) {
    final grades = <String, double>{};
    for (final entry in value
        .split(';')
        .where((entry) => entry.trim().isNotEmpty)) {
      final separator = entry.indexOf(':');
      if (separator <= 0 || separator == entry.length - 1) {
        throw FormatException('Invalid grade entry "$entry".');
      }

      final courseId = entry.substring(0, separator).trim();
      final gradeText = entry.substring(separator + 1).trim();
      final grade = double.tryParse(gradeText);
      if (courseId.isEmpty ||
          grade == null ||
          grade < 0 ||
          grade > 100) {
        throw FormatException('Invalid grade entry "$entry".');
      }
      grades[courseId] = grade;
    }
    return grades;
  }
}
