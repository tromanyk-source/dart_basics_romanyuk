import 'dart:convert';

import 'package:dart_basics_romanyuk/models/student.dart';
import 'package:dart_basics_romanyuk/models/university.dart';
import 'package:dart_basics_romanyuk/utils/data_processor.dart';
import 'package:dart_basics_romanyuk/utils/csv_parser.dart';
import 'package:test/test.dart';

Student _student(
  String id,
  int birthYear,
  List<String> courses,
  Map<String, double> grades,
) => Student(
  id: id,
  firstName: 'Student',
  lastName: id,
  birthDate: DateTime(birthYear, 1, 1),
  enrolledCourses: courses,
  grades: grades,
);

void main() {
  group('Collection processing', () {
    test('filters even numbers and counts words case-insensitively', () {
      expect(DataProcessor.filterEvenNumbers([1, 2, 4, 7]), [2, 4]);
      expect(DataProcessor.countWords('Dart, dart! Maps.'), {
        'dart': 2,
        'maps': 1,
      });
    });

    test('sorts students by GPA without changing the source list', () {
      final students = [
        _student('S101', 2004, ['DART101'], {'DART101': 70}),
        _student('S102', 2003, ['DART101'], {'DART101': 95}),
      ];

      final sorted = DataProcessor.sortStudentsByGPA(students);

      expect(sorted.map((student) => student.id), ['S102', 'S101']);
      expect(students.first.id, 'S101');
    });

    test('finds common courses and groups students by birth year', () {
      final students = [
        _student('S101', 2004, ['DART101', 'FLUTTER101'], {}),
        _student('S102', 2003, ['DART101'], {}),
        _student('S103', 2004, ['DART101'], {}),
      ];

      expect(DataProcessor.findCommonCourses(students), {'DART101'});
      expect(DataProcessor.groupStudentsByYear(students)[2004], [
        students[0],
        students[2],
      ]);
    });

    test('calculates average percentage grades for each course', () {
      final students = [
        _student('S101', 2004, [], {'DART101': 80, 'DART201': 90}),
        _student('S102', 2003, [], {'DART101': 100}),
      ];

      expect(DataProcessor.calculateAverageGradesByCourse(students), {
        'DART101': 90,
        'DART201': 90,
      });
    });

    test('generates a JSON-serializable university report', () {
      final university = University(
        name: 'Dart University',
        students: [
          _student('S101', 2004, ['DART101'], {'DART101': 92}),
        ],
      );

      final report = DataProcessor.generateReport(university);
      final decodedReport = jsonDecode(jsonEncode(report)) as List<dynamic>;

      expect(decodedReport.first['name'], 'Dart University');
      expect(decodedReport.first['statistics']['studentCount'], 1);
      expect(decodedReport[1]['students'].first['id'], 'S101');
      expect(decodedReport[2]['grades']['DART101'], 92);
    });
  });

  group('CSV processing', () {
    test('parses quoted fields and escaped quotation marks', () {
      expect(CsvParser.parse('id,note\nS1,"A ""quoted"" note, here"'), [
        ['id', 'note'],
        ['S1', 'A "quoted" note, here'],
      ]);
    });

    test('creates students from CSV headers and records', () {
      const csv =
          'id,firstName,lastName,birthDate,enrolledCourses,grades\n'
          'S101,"Taras, Ivan",Romanyuk,2004-03-12,DART101,DART101:92';

      final students = DataProcessor.parseStudentsCsv(csv);

      expect(students, hasLength(1));
      expect(students.single.firstName, 'Taras, Ivan');
      expect(students.single.grades, {'DART101': 92});
    });

    test('reports missing headers and malformed quoted fields', () {
      expect(
        () => DataProcessor.parseStudentsCsv('id,firstName\nS1,Taras'),
        throwsFormatException,
      );
      expect(
        () => CsvParser.parse('id,name\nS1,"Taras'),
        throwsFormatException,
      );
    });
  });
}
