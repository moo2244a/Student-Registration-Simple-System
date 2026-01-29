import 'dart:io';

import 'student.dart';
import 'subject.dart';
import 'subject_model.dart';

class RegisterStudentInSubject {
  (List<Student> student, List<Subject> subject) call({
    required List<Student> allStudent,
    required List<Subject> allsubject,
  }) {
    RegisterSubject registerSubject = RegisterSubject();
    print("\nEnter student ssn: ");
    final ssn = int.parse(stdin.readLineSync()!);

    final list = allStudent.where((test) => test.ssn == ssn).toList();
    if (list.isEmpty) {
      print("This Student snn already is not exists ");
      return (allStudent, allsubject);
    } else {
      print(list.first.tostring0());
      print("________________________________________________");

      print("Do you want to add a subject for this student? (y/n): ");
      final state = stdin.readLineSync()!;
      if (state == "y") {
        final register = registerSubject(
          allsubject: allsubject,
          student: list.first,
        );
        final studentUpdate = register.$1;
        final index = allStudent.indexWhere(
          (test) => test.ssn == studentUpdate.ssn,
        );
        allStudent[index] = studentUpdate;
        allsubject = register.$2;
        return (allStudent, allsubject);
      } else if (state == "n") {
        return (allStudent, allsubject);
      } else {
        print("enter y or n");
        return (allStudent, allsubject);
      }
    }
  }
}

class RegisterSubject {
  (Student, List<Subject> allsubject) call({
    required Student student,
    required List<Subject> allsubject,
  }) {
    String choice;
    do {
      stdout.write("Enter subject code: ");
      final subjectCode = stdin.readLineSync();

      final thisSubjectCode =
          allsubject
              .where((toElement) => toElement.code == subjectCode)
              .toList();

      if (thisSubjectCode.isEmpty) {
        print("Subject not found.");
      } else if (student.subjectsMy.contains(thisSubjectCode.first)) {
        print("You are already registered in this subject.");
      } else {
        if (student.numberOfHoursMy >= thisSubjectCode.first.numberOfHours) {
          thisSubjectCode.first.numberOfStudentsRegistered++;
          student.numberOfHoursMy -= thisSubjectCode.first.numberOfHours;
          student.numberOfHoursMyWorking += thisSubjectCode.first.numberOfHours;
          student.subjectsMy.add(
            SubjectModel.fromEntity(thisSubjectCode.first),
          );
          print("Subject added successfully!");
        } else {
          print("Not enough credit hours.");
        }
      }

      print("Do you want to add another subject? (y/n): ");
      choice = stdin.readLineSync()!;
    } while (choice == 'y' || choice == 'Y');
    return (student, allsubject);
  }
}
