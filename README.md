# Практична робота: основи мови Dart

Цей проєкт створено для практичної роботи з дисципліни «Програмування для мобільних платформ». У ньому я знайомлюся з основними можливостями мови Dart і закріплюю матеріал на простих консольних програмах.

## Що розглядається

- змінні та типи даних;
- функції;
- класи й об'єкти;
- колекції;
- асинхронне програмування.

## Структура проєкту

- `bin/task1_variables.dart` — приклади змінних, типів даних і базових операцій;
- `bin/task2_functions.dart` — звичайні функції, рекурсія, колекційні методи та аналіз тексту;
- `bin/task3_classes.dart` — демонстрація університету, студентів, курсів і викладачів;
- `bin/task4_collections.dart` — приклади списків, множин, мап і обробки даних;
- `bin/task5_async.dart` — асинхронні запити, потоки та робота з JSON-файлами;
- `lib/models/` — моделі людей, студентів, викладачів, курсів та університету;
- `lib/utils/data_processor.dart` — фільтрація, групування та аналіз даних студентів;
- `data/students.csv` — приклад CSV-файлу з даними студентів;
- `data/students.json` — приклад JSON-файлу для асинхронної обробки;
- `test/` — unit-тести функцій, моделей, обробки даних та асинхронних операцій;
- `docs/university-class-diagram.md` — UML-діаграма класів університету;
- `pubspec.yaml` — налаштування Dart-проєкту;
- `analysis_options.yaml` — налаштування статичного аналізу.

Інші завдання та допоміжні файли додаватимуться поступово.

## Запуск

Для роботи потрібен Dart SDK версії 3.13 або новішої. У терміналі з кореневої папки проєкту виконайте:

```shell
dart pub get
dart run bin/task1_variables.dart
dart run bin/task2_functions.dart
dart run bin/task3_classes.dart
dart run bin/task4_collections.dart
dart run bin/task5_async.dart
```

Програма 4 читає `data/students.csv` і записує звіт у
`output/data_analysis_report.json`.
Програма 5 читає `data/students.json` і зберігає оброблені дані в
`output/processed_students.json`.

Unit-тести можна запустити командою `dart test`.

UML-діаграма системи університету доступна в
[`docs/university-class-diagram.md`](docs/university-class-diagram.md).
