import 'course.dart';
import 'professor.dart';
import 'student.dart';

class University {
  final String name;
  final List<Student> students;
  final List<Professor> professors;
  final List<Course> courses;

  University({
    required this.name,
    List<Student>? students,
    List<Professor>? professors,
    List<Course>? courses,
  }) : students = List.of(students ?? const []),
       professors = List.of(professors ?? const []),
       courses = List.of(courses ?? const []);

  void addStudent(Student student) {
    if (findStudentById(student.id) != null) {
      throw StateError('A student with id ${student.id} already exists.');
    }
    students.add(student);
  }

  void removeStudent(String studentId) {
    students.removeWhere((student) => student.id == studentId);
  }

  void updateStudent(Student updatedStudent) {
    final studentIndex = students.indexWhere(
      (student) => student.id == updatedStudent.id,
    );
    if (studentIndex == -1) {
      throw ArgumentError.value(
        updatedStudent.id,
        'studentId',
        'Student not found.',
      );
    }
    students[studentIndex] = updatedStudent;
  }

  Student? findStudentById(String id) {
    for (final student in students) {
      if (student.id == id) {
        return student;
      }
    }
    return null;
  }

  List<Student> getStudentsByCourse(String courseId) => students
      .where((student) => student.enrolledCourses.contains(courseId))
      .toList();

  List<Course> getAvailableCoursesForStudent(String studentId) {
    final student = findStudentById(studentId);
    if (student == null) {
      throw ArgumentError.value(studentId, 'studentId', 'Student not found.');
    }

    return courses
        .where(
          (course) =>
              !student.enrolledCourses.contains(course.id) &&
              course.canStudentEnroll(student),
        )
        .toList();
  }

  void addProfessor(Professor professor) {
    if (professors.any((item) => item.id == professor.id)) {
      throw StateError('A professor with id ${professor.id} already exists.');
    }
    professors.add(professor);
  }

  void addCourse(Course course) {
    if (courses.any((item) => item.id == course.id)) {
      throw StateError('A course with id ${course.id} already exists.');
    }
    courses.add(course);
  }

  Map<String, Object> generateStatistics() {
    final studentsWithGrades = students
        .where((student) => student.grades.isNotEmpty)
        .toList();
    final averageGpa = studentsWithGrades.isEmpty
        ? 0.0
        : studentsWithGrades.fold<double>(
                0,
                (sum, student) => sum + student.gpa,
              ) /
              studentsWithGrades.length;

    return {
      'studentCount': students.length,
      'professorCount': professors.length,
      'courseCount': courses.length,
      'averageGpa': averageGpa,
    };
  }
}
