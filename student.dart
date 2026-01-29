import 'subject_model.dart';

class Student {
  Student({required this.nameStudent, required this.ssn});
  final String nameStudent;
  final int ssn;

  int numberOfHoursMy = 18;
  final List<SubjectModel> subjectsMy = [];

  int numberOfHoursMyWorking = 0;

  final List<SubjectModel> subjectsFinish = [];
  String tostring0() => """
Student Name:$nameStudent
Available Hours:$numberOfHoursMy
subjectsMy:${subjectsMy.map((action) => action.toString0()).toList()}
""";
}
