class Subject {
  Subject({
    required this.code,
    required this.nameSubject,
    required this.numberOfHours,
    this.numberOfStudentsRegistered = 0,
  });
  final String code;
  final String nameSubject;
  final int numberOfHours;
  int numberOfStudentsRegistered = 0;
}
