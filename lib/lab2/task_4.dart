import 'dart:io';

void main() {
  List<int> mylist1 = [1, 2, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  List<int> mylist2 = [2, 3, 4, 5, 6, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];
  List<int> commonElements = [];
  for (int i = 0; i < mylist1.length; i++) {
    for (int j = 0; j < mylist2.length; j++) {
      if (mylist1[i] == mylist2[j]) {
        commonElements.add(mylist1[i]);
      }
    }
  }
  List<int> removeDuplicates = commonElements.toSet().toList();
  stdout.writeln('The common elements are: $removeDuplicates');
}
