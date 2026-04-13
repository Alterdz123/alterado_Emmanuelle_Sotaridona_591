import 'package:modelhandling/model/student.dart';

class StudentService {
  Future<List<Student>> fetchStudents() async {
    await Future.delayed(const Duration(seconds: 2));

    final rawData = [
      {'id': '2', 'name': 'Juan dela', 'age': 20, 'gpa': 1.5},
      {'id': '3', 'name': 'Emman men', 'age': 21, 'gpa': 1.5},
      {'id': '4', 'name': 'Mama mo', 'age': 20, 'gpa': 1.75},
    ];
    return rawData.map((data) => Student.fromMap(data)).toList();
  }
}
