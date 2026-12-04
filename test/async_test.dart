import 'dart:io';

import '../bin/task5_async.dart' as async_demo;
import 'package:test/test.dart';

void main() {
  group('Asynchronous operations', () {
    test(
      'fetches known student data and reports unknown identifiers',
      () async {
        final student = await async_demo.fetchStudentData('S101');

        expect(student['id'], 'S101');
        expect(student['firstName'], 'Taras');
        await expectLater(
          async_demo.fetchStudentData('S999'),
          throwsArgumentError,
        );
      },
    );

    test('streams each demo student', () async {
      final students = await async_demo.studentStream().toList();

      expect(students.map((student) => student['id']), [
        'S101',
        'S102',
        'S103',
      ]);
    });

    test('saves and reloads JSON records', () async {
      final temporaryDirectory = await Directory.systemTemp.createTemp(
        'dart_async_test_',
      );
      addTearDown(() async {
        await temporaryDirectory.delete(recursive: true);
      });

      final filename =
          '${temporaryDirectory.path}${Platform.pathSeparator}students.json';
      final students = <Map<String, Object?>>[
        {'id': 'S101', 'firstName': 'Taras'},
      ];

      await async_demo.saveStudentsToFile(students, filename);
      final loaded = await async_demo.loadStudentsFromFile(filename);

      expect(loaded, students);
    });

    test('rejects invalid JSON and JSON that is not an array', () async {
      final temporaryDirectory = await Directory.systemTemp.createTemp(
        'dart_async_test_',
      );
      addTearDown(() async {
        await temporaryDirectory.delete(recursive: true);
      });

      final malformedJson =
          '${temporaryDirectory.path}${Platform.pathSeparator}malformed.json';
      await File(malformedJson).writeAsString('{invalid');
      await expectLater(
        async_demo.loadStudentsFromFile(malformedJson),
        throwsFormatException,
      );

      final jsonObject =
          '${temporaryDirectory.path}${Platform.pathSeparator}object.json';
      await File(jsonObject).writeAsString('{"student":"S101"}');
      await expectLater(
        async_demo.loadStudentsFromFile(jsonObject),
        throwsFormatException,
      );
    });

    test('surfaces file read errors', () async {
      final temporaryDirectory = await Directory.systemTemp.createTemp(
        'dart_async_test_',
      );
      addTearDown(() async {
        await temporaryDirectory.delete(recursive: true);
      });
      final missingFile =
          '${temporaryDirectory.path}${Platform.pathSeparator}missing.json';

      await expectLater(
        async_demo.loadStudentsFromFile(missingFile),
        throwsA(isA<FileSystemException>()),
      );
    });
  });
}
