# Результати запуску

Наведені нижче підсумки отримані під час фактичного запуску 4 грудня 2026
року на Dart SDK 3.14.0 у Windows x64. Це вибрані рядки з термінала;
повні скриншоти запусків ще потрібно додати до `docs/screenshots/`.

## Завдання 1 — змінні й типи

```text
int: 24 students
double: $1250.50
Set removes duplicates: {Dart, Flutter, Testing}
Taras studies Dart.
```

## Завдання 2 — функції

```text
Sum: 12
Average: 10.0
Text analysis: 4 words, 25 characters
Fibonacci sequence: [0, 1, 1, 2, 3, 5, 8, 13]
Factorial of 5: 120
```

## Завдання 3 — класи та об'єкти

```text
Available courses: [Course(id: DART201, name: Advanced Dart, credits: 3)]
Updated student record: Student(id: S001, name: Taras Romanyuk, age: 22, GPA: 3.85)
People and their roles:
Student: Taras Romanyuk, age 22
Professor: Olena Koval, age 44
```

## Завдання 4 — колекції та аналіз CSV

```text
Loaded 4 students from data/students.csv.
Average grades by course: {DART101: 84.66666666666667, FLUTTER101: 91.0}
{section: university, name: Dart University, statistics: {studentCount: 4, professorCount: 0, courseCount: 2, averageGpa: 3.3000000000000003}}
Report saved to output/data_analysis_report.json.
```

## Завдання 5 — асинхронність

```text
Loaded students concurrently: 3
Fetch time: concurrent 344 ms, sequential 501 ms
Processing time: sequential 336 ms, concurrent 118 ms
Saved 3 processed records to output/processed_students.json.
```

Час залежить від середовища й може відрізнятися в наступних запусках.
JSON-файли звітів зберігаються в `output/`.

## Аналіз і тести

```text
dart analyze
No issues found!

dart test
All tests passed!
```

Під час запуску пройшли 24 тести. LCOV-звіт для `lib/` показав покриття
256 із 373 рядків (68,6%); його збережено в `docs/coverage.lcov`.
