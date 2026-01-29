import 'subject.dart';
import 'subject_model.dart';

class PrintSubjectUseCase {
  void call(List<Subject> listEntity) {
    if (listEntity.isEmpty) {
      print("There are no materials");
    } else {
      final listModel = listEntity.map((e) => SubjectModel.fromEntity(e));
      print(
        "counter    code   name    numberOfHours    numberOfStudentsRegistered ",
      );
      int i = 0;
      for (var element in listModel) {
        i++;
        print("$i     ${element.toString0()}");
      }
    }
  }
}
