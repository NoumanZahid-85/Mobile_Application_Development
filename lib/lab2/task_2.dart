import 'dart:io';

void main() {
  stdout.writeln('Enter a number:');
  int number = int.parse(stdin.readLineSync() ?? '0');
  if (number % 2 == 0) {
    stdout.writeln('The number is even.');
  } else {
    stdout.writeln('The number is odd.');
  }
}
