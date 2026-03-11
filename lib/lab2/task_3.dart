import 'dart:io';

void main() {
  List<int> mylist = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  for (int i = 0; i < mylist.length; i++) {
    if (mylist[i] > 5) {
      stdout.writeln(mylist[i]);
    }
  }
}
