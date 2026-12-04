import 'student.dart';

class Course {
  final String id;
  final String name;
  final String description;
  final int credits;
  final String instructor;
  final List<String> prerequisites;

  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.credits,
    required this.instructor,
    List<String>? prerequisites,
  }) : prerequisites = List.of(prerequisites ?? const []);

  bool hasPrerequisites() => prerequisites.isNotEmpty;

  bool canStudentEnroll(Student student) {
    final passedCourses = student.getPassedCourses().toSet();
    return prerequisites.every(passedCourses.contains);
  }

  @override
  String toString() => 'Course(id: $id, name: $name, credits: $credits)';
}
