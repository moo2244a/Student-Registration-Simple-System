import 'dart:io';

import 'subject.dart';

class AddSubjectUseCase {
  List<Subject> call({required List<Subject> allSubjectOld}) {
    print("\nEnter subject code: ");
    final code = stdin.readLineSync()!;
    print("\nEnter subject name: ");
    final name = stdin.readLineSync()!;
    print("\nEnter subject number of hours: ");
    final numberOfHours = int.parse(stdin.readLineSync()!);
    final subject = Subject(
      code: code,
      nameSubject: name,
      numberOfHours: numberOfHours,
    );
    final list = allSubjectOld.where((test) => test.code == code).toList();
    if (list.isNotEmpty) {
      print("This material code already exists ");
    } else {
      allSubjectOld.add(subject);
      print("This material was added successfully ");
    }

    return allSubjectOld;
  }
}
