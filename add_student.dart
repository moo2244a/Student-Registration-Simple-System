import 'dart:io';

import 'student.dart';

class AddStudentUseCase {
  List<Student> call({required List<Student> allStudentOld}) {
    print("\nEnter student ssn: ");
    final ssn = int.parse(stdin.readLineSync()!);
    print("\nEnter student nameStudent: ");
    final name = stdin.readLineSync()!;

    final student = Student(ssn: ssn, nameStudent: name);
    final list = allStudentOld.where((test) => test.ssn == ssn).toList();
    if (list.isNotEmpty) {
      print("This Student snn already exists ");
    } else {
      allStudentOld.add(student);
      print("This Student was added successfully ");
    }

    return allStudentOld;
  }
}
