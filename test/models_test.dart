import 'dart:convert';

import 'package:dart_basics_romanyuk/models/course.dart';
import 'package:dart_basics_romanyuk/models/person.dart';
import 'package:dart_basics_romanyuk/models/professor.dart';
import 'package:dart_basics_romanyuk/models/student.dart';
import 'package:dart_basics_romanyuk/models/university.dart';
import 'package:test/test.dart';

Student _student({
  String id = 'S101',
  List<String> courses = const [],
  Map<String, double> grades = const {},
}) => Student(
  id: id,
  firstName: 'Taras',
  lastName: 'Romanyuk',
  birthDate: DateTime(2004, 3, 12),
  enrolledCourses: courses,
  grades: grades,
);

void main() {
  test('uses the Person interface for different roles', () {
    final people = <Person>[
      _student(),
      Professor(
        id: 'P101',
        firstName: 'Olena',
        lastName: 'Koval',
        birthDate: DateTime(1982, 4, 12),
        department: 'Computer Science',
        salary: 42000,
      ),
    ];

    expect(people.map((person) => person.role), ['Student', 'Professor']);
    expect(people.map((person) => person.fullName), [
      'Taras Romanyuk',
      'Olena Koval',
    ]);
  });

  group('Student', () {
    test('calculates GPA and passed courses from percentage grades', () {
      final student = _student(
        courses: ['DART101', 'DART102', 'DART103'],
        grades: {'DART101': 92, 'DART102': 65, 'DART103': 40},
      );

      expect(student.gpa, 2);
      expect(student.getPassedCourses(), ['DART101', 'DART102']);
    });

    test('requires enrollment and valid percentage grades', () {
      final student = _student(courses: ['DART101']);

      expect(() => student.addGrade('DART102', 90), throwsStateError);
      expect(() => student.addGrade('DART101', 101), throwsArgumentError);
      student.addGrade('DART101', 90);
      expect(student.getPassedCourses(), ['DART101']);
    });

    test('round-trips JSON data', () {
      final student = _student(
        courses: ['DART101'],
        grades: {'DART101': 95},
      );
      final json = jsonDecode(jsonEncode(student.toJson()));
      final restored = Student.fromJson(json as Map<String, dynamic>);

      expect(restored.id, student.id);
      expect(restored.fullName, student.fullName);
      expect(restored.enrolledCourses, student.enrolledCourses);
      expect(restored.grades, student.grades);
    });
  });

  group('Courses and university', () {
    test('checks prerequisites against passed courses', () {
      final student = _student(
        courses: ['DART101'],
        grades: {'DART101': 75},
      );
      final advancedCourse = Course(
        id: 'DART201',
        name: 'Advanced Dart',
        description: 'Advanced topics',
        credits: 3,
        instructor: 'Olena Koval',
        prerequisites: ['DART101'],
      );

      expect(advancedCourse.hasPrerequisites(), isTrue);
      expect(advancedCourse.canStudentEnroll(student), isTrue);
      expect(
        advancedCourse.canStudentEnroll(_student(courses: ['DART101'])),
        isFalse,
      );
    });

    test('creates, reads, updates, and removes students', () {
      final university = University(name: 'Dart University');
      final student = _student(
        courses: ['DART101'],
        grades: {'DART101': 95},
      );

      university.addStudent(student);
      expect(university.findStudentById('S101'), same(student));
      expect(university.getStudentsByCourse('DART101'), [student]);
      expect(() => university.addStudent(student), throwsStateError);

      final updatedStudent = Student(
        id: student.id,
        firstName: 'Taras',
        lastName: 'Updated',
        birthDate: student.birthDate,
        enrolledCourses: student.enrolledCourses,
        grades: student.grades,
      );
      university.updateStudent(updatedStudent);
      expect(university.findStudentById('S101'), same(updatedStudent));
      expect(university.generateStatistics()['studentCount'], 1);
      expect(university.generateStatistics()['averageGpa'], 4.0);
      expect(
        () => university.updateStudent(_student(id: 'S999')),
        throwsArgumentError,
      );

      university.removeStudent('S101');
      expect(university.findStudentById('S101'), isNull);
    });
  });
}
