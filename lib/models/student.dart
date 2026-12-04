import 'person.dart';

class Student extends Person {
  final List<String> enrolledCourses;
  final Map<String, double> grades;

  Student({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.birthDate,
    List<String>? enrolledCourses,
    Map<String, double>? grades,
  }) : enrolledCourses = List.of(enrolledCourses ?? const []),
       grades = Map.of(grades ?? const {});

  @override
  String get role => 'Student';

  double get gpa {
    if (grades.isEmpty) {
      return 0;
    }
    final total = grades.values.fold<double>(
      0,
      (sum, grade) => sum + _gradePoints(grade),
    );
    return total / grades.length;
  }

  void enrollInCourse(String courseId) {
    if (!enrolledCourses.contains(courseId)) {
      enrolledCourses.add(courseId);
    }
  }

  void addGrade(String courseId, double grade) {
    if (!enrolledCourses.contains(courseId)) {
      throw StateError('Student must be enrolled before receiving a grade.');
    }
    if (grade < 0 || grade > 100) {
      throw ArgumentError.value(grade, 'grade', 'Must be between 0 and 100.');
    }
    grades[courseId] = grade;
  }

  List<String> getPassedCourses() => grades.entries
      .where((entry) => entry.value >= 60)
      .map((entry) => entry.key)
      .toList();

  Map<String, Object?> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'birthDate': birthDate.toIso8601String(),
    'enrolledCourses': enrolledCourses,
    'grades': grades,
  };

  factory Student.fromJson(Map<String, dynamic> json) {
    final courses =
        (json['enrolledCourses'] as List<dynamic>? ?? const []).cast<String>();
    final rawGrades = json['grades'] as Map<String, dynamic>? ?? const {};

    return Student(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      enrolledCourses: courses,
      grades: rawGrades.map(
        (courseId, grade) =>
            MapEntry(courseId, (grade as num).toDouble()),
      ),
    );
  }

  @override
  String toString() =>
      'Student(id: $id, name: $fullName, age: $age, GPA: ${gpa.toStringAsFixed(2)})';

  static double _gradePoints(double grade) {
    if (grade >= 90) {
      return 4.0;
    }
    if (grade >= 82) {
      return 3.7;
    }
    if (grade >= 75) {
      return 3.3;
    }
    if (grade >= 67) {
      return 3.0;
    }
    if (grade >= 60) {
      return 2.0;
    }
    if (grade >= 50) {
      return 1.0;
    }
    return 0;
  }
}
