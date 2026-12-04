import 'package:dart_basics_romanyuk/models/course.dart';
import 'package:dart_basics_romanyuk/models/person.dart';
import 'package:dart_basics_romanyuk/models/professor.dart';
import 'package:dart_basics_romanyuk/models/student.dart';
import 'package:dart_basics_romanyuk/models/university.dart';

void main() {
  print('=== University Management System Demo ===');
  runUniversityDemo();
}

void runUniversityDemo() {
  final university = University(name: 'Dart University');
  final professor = Professor(
    id: 'P001',
    firstName: 'Olena',
    lastName: 'Koval',
    birthDate: DateTime(1982, 4, 12),
    department: 'Computer Science',
    salary: 42000,
  );
  university.addProfessor(professor);

  final introCourse = Course(
    id: 'DART101',
    name: 'Introduction to Dart',
    description: 'Basic Dart syntax and types',
    credits: 4,
    instructor: professor.fullName,
  );
  final advancedCourse = Course(
    id: 'DART201',
    name: 'Advanced Dart',
    description: 'Object-oriented and functional Dart',
    credits: 3,
    instructor: professor.fullName,
    prerequisites: [introCourse.id],
  );
  university
    ..addCourse(introCourse)
    ..addCourse(advancedCourse);
  professor
    ..assignCourse(introCourse.id)
    ..assignCourse(advancedCourse.id);

  final student = Student(
    id: 'S001',
    firstName: 'Taras',
    lastName: 'Romanyuk',
    birthDate: DateTime(2004, 3, 12),
  );
  university.addStudent(student);
  student
    ..enrollInCourse(introCourse.id)
    ..addGrade(introCourse.id, 92);

  final availableCourses = university.getAvailableCoursesForStudent(student.id);
  print('University: ${university.name}');
  print('Professor: ${professor.fullName} (${professor.role})');
  print(student);
  print('Passed courses: ${student.getPassedCourses()}');
  print('Available courses: $availableCourses');

  if (availableCourses.isNotEmpty) {
    final nextCourse = availableCourses.first;
    final updatedStudent = Student(
      id: student.id,
      firstName: student.firstName,
      lastName: student.lastName,
      birthDate: student.birthDate,
      enrolledCourses: [...student.enrolledCourses, nextCourse.id],
      grades: {...student.grades, nextCourse.id: 88},
    );
    university.updateStudent(updatedStudent);
    print('Updated student record: $updatedStudent');
  }

  print('People and their roles:');
  for (final person in <Person>[student, professor]) {
    print('${person.role}: ${person.fullName}, age ${person.age}');
  }

  print('Statistics: ${university.generateStatistics()}');
}
