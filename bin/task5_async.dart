import 'dart:async';
import 'dart:convert';
import 'dart:io';

const _apiStudents = <String, Map<String, Object?>>{
  'S101': {
    'id': 'S101',
    'firstName': 'Taras',
    'lastName': 'Romanyuk',
    'courses': ['DART101', 'FLUTTER101'],
  },
  'S102': {
    'id': 'S102',
    'firstName': 'Olena',
    'lastName': 'Koval',
    'courses': ['DART101'],
  },
  'S103': {
    'id': 'S103',
    'firstName': 'Maksym',
    'lastName': 'Melnyk',
    'courses': ['DART101', 'FLUTTER101'],
  },
};

Future<void> main() async {
  print('=== Dart Async Programming Demo ===');
  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}

Future<Map<String, Object?>> fetchStudentData(String studentId) async {
  await Future<void>.delayed(const Duration(milliseconds: 150));
  final student = _apiStudents[studentId];
  if (student == null) {
    throw ArgumentError.value(studentId, 'studentId', 'Student not found.');
  }
  return Map<String, Object?>.of(student);
}

Future<List<Map<String, Object?>>> loadStudentsFromFile(
  String filename,
) async {
  final contents = await File(filename).readAsString();
  final decoded = jsonDecode(contents);
  if (decoded is! List) {
    throw FormatException('Expected a JSON array in "$filename".');
  }

  return decoded.map((record) {
    if (record is! Map<String, dynamic>) {
      throw FormatException('Each student record in "$filename" must be an object.');
    }
    return Map<String, Object?>.from(record);
  }).toList();
}

Future<void> saveStudentsToFile(
  List<Map<String, Object?>> students,
  String filename,
) async {
  final file = File(filename);
  await file.parent.create(recursive: true);
  await file.writeAsString(
    const JsonEncoder.withIndent('  ').convert(students),
  );
}

Stream<Map<String, Object?>> studentStream() async* {
  for (final student in _apiStudents.values) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    yield student;
  }
}

Future<void> demonstrateFutures() async {
  print('\n-- Futures --');
  const studentIds = ['S101', 'S102', 'S103'];

  final concurrentTimer = Stopwatch()..start();
  final students = await Future.wait(studentIds.map(fetchStudentData));
  concurrentTimer.stop();
  print('Loaded students concurrently: ${students.length}');

  final sequentialTimer = Stopwatch()..start();
  for (final studentId in studentIds) {
    await fetchStudentData(studentId);
  }
  sequentialTimer.stop();
  print(
    'Fetch time: concurrent ${concurrentTimer.elapsedMilliseconds} ms, '
    'sequential ${sequentialTimer.elapsedMilliseconds} ms',
  );

  try {
    await fetchStudentData('S999');
  } on ArgumentError catch (error) {
    print('Handled missing student: $error');
  }

  try {
    await fetchStudentData('S101').timeout(
      const Duration(milliseconds: 1),
    );
  } on TimeoutException {
    print('Handled request timeout.');
  }
}

Future<void> demonstrateStreams() async {
  print('\n-- Streams --');
  final completed = Completer<void>();

  studentStream()
      .map((student) => '${student['firstName']} ${student['lastName']}')
      .listen(
        (fullName) => print('Stream student: $fullName'),
        onError: (Object error, StackTrace stackTrace) {
          if (!completed.isCompleted) {
            completed.completeError(error, stackTrace);
          }
        },
        onDone: () {
          if (!completed.isCompleted) {
            completed.complete();
          }
        },
      );

  await completed.future;
}

Future<void> demonstrateFileOperations() async {
  print('\n-- Async file processing --');
  final students = await loadStudentsFromFile('data/students.json');

  final sequentialTimer = Stopwatch()..start();
  final sequentialResults = <Map<String, Object?>>[];
  for (final student in students) {
    sequentialResults.add(await _processStudent(student));
  }
  sequentialTimer.stop();

  final concurrentTimer = Stopwatch()..start();
  final concurrentResults = await Future.wait(students.map(_processStudent));
  concurrentTimer.stop();

  const outputPath = 'output/processed_students.json';
  await saveStudentsToFile(concurrentResults, outputPath);
  print('Loaded ${students.length} students from data/students.json.');
  print(
    'Processing time: sequential '
    '${sequentialTimer.elapsedMilliseconds} ms, concurrent '
    '${concurrentTimer.elapsedMilliseconds} ms',
  );
  print('Saved ${concurrentResults.length} processed records to $outputPath.');
}

Future<Map<String, Object?>> _processStudent(
  Map<String, Object?> student,
) async {
  await Future<void>.delayed(const Duration(milliseconds: 100));
  final firstName = student['firstName'] as String;
  final lastName = student['lastName'] as String;
  final courses = student['courses'] as List<dynamic>;

  return {
    ...student,
    'fullName': '$firstName $lastName',
    'courseCount': courses.length,
  };
}
