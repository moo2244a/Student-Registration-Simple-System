import 'subject.dart';

class SubjectModel extends Subject {
  SubjectModel({
    required super.code,
    required super.nameSubject,
    required super.numberOfHours,
    super.numberOfStudentsRegistered,
  });

  factory SubjectModel.fromEntity(Subject subject) {
    return SubjectModel(
      code: subject.code,
      nameSubject: subject.nameSubject,
      numberOfHours: subject.numberOfHours,
      numberOfStudentsRegistered: subject.numberOfStudentsRegistered,
    );
  }

  String toString0() {
    return "${code}   ${nameSubject}   ${numberOfHours}   ${numberOfStudentsRegistered}";
  }
}
