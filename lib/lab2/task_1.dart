import 'dart:io';

void main() {
  stdout.writeln('Enter your name:');
  String name = stdin.readLineSync() ?? '';
  stdout.write('Enter your age:');
  int age = int.parse(stdin.readLineSync() ?? '0');
  int remainingYears = 100 - age;
  stdout.writeln(
    'Hello, $name! You are $age years old. You will be 100 years old in $remainingYears years.',
  );
}
