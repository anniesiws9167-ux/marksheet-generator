import 'dart:io';

void main() {
  stdout.write('Enter student name: ');
  String name = stdin.readLineSync() ?? '';

  List<String> subjects = [
    'English',
    'Mathematics',
    'Computer',
    'Science',
    'Accountancy'
  ];

  List<int> marks = [];

  for (var subject in subjects) {
    stdout.write('Enter marks for $subject (0-100): ');
    int? mark = int.tryParse(stdin.readLineSync() ?? '');
    while (mark == null || mark < 0 || mark > 100) {
      stdout.write('Invalid input. Enter marks for $subject again (0-100): ');
      mark = int.tryParse(stdin.readLineSync() ?? '');
    }
    marks.add(mark);
  }

  int total = marks.reduce((a, b) => a + b);
  double percentage = total / subjects.length;

  String grade;
  if (percentage >= 90) {
    grade = 'A+';
  } else if (percentage >= 80) {
    grade = 'A';
  } else if (percentage >= 70) {
    grade = 'B';
  } else if (percentage >= 60) {
    grade = 'C';
  } else if (percentage >= 40) {
    grade = 'D';
  } else {
    grade = 'F';
  }

  bool passed = marks.every((m) => m >= 35);

  print('\n----- MARKSHEET -----');
  print('Name: $name');
  for (int i = 0; i < subjects.length; i++) {
    print('${subjects[i]}: ${marks[i]}');
  }
  print('Total: $total');
  print('Percentage: ${percentage.toStringAsFixed(2)}%');
  print('Grade: $grade');
  print('Result: ${passed ? "PASS" : "FAIL"}');
}