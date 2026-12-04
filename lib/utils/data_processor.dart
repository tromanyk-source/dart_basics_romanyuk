import '../models/student.dart';
import '../models/university.dart';

class DataProcessor {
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
}
