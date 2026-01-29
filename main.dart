import 'dart:io';

import 'add_student.dart';
import 'add_subject.dart';
import 'print_subject.dart';
import 'register_student_in_subject.dart';
import 'student.dart';
import 'subject.dart';

main() {
  List<Subject> allSubjects = [];
  List<Student> allStudents = [];

  AddSubjectUseCase addSubjectUseCase = AddSubjectUseCase();
  PrintSubjectUseCase printSubjectUseCase = PrintSubjectUseCase();
  AddStudentUseCase addStudentUseCase = AddStudentUseCase();
  RegisterStudentInSubject registerStudentInSubject =
      RegisterStudentInSubject();
  while (true) {
    print("1 Add New Subject");
    print("2 Display All Subjects");
    print("3 Add New Student");
    print("4 Register Student in Subject");
    print("5 Exit");
    print("\n-----------------------------------------------");
    print("\n👉  Enter your choice: ");
    final num = int.tryParse(stdin.readLineSync()!);
    if (num == null) {
      print("error in enter number");
    } else {
      try {
        switch (num) {
          case 1:
            allSubjects = addSubjectUseCase(allSubjectOld: allSubjects);
          case 2:
            printSubjectUseCase(allSubjects);
          case 3:
            allStudents = addStudentUseCase(allStudentOld: allStudents);
          case 4:
            final register = registerStudentInSubject(
              allStudent: allStudents,
              allsubject: allSubjects,
            );
            allStudents = register.$1;
            allSubjects = register.$2;
          case 5:
            print("👋 Program exited");
            exit(0);
          default:
        }
      } catch (e) {
        print("error enter of the data type");
      }
    }
  }
}
