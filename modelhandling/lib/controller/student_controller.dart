import 'package:modelhandling/model/student.dart';

class StudentController {
  final List<Student> _students = [];

  List<Student> getAllStudents() {
    return List.unmodifiable(_students);
  }

  void addStudent(String id, String name, String course, double gpa) {
    final student = Student(id: id, name: name, course: course, gpa: gpa);
    _students.add(student);
  }

  Student? findById(String id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  bool deleteStudent(String id) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      _students.removeAt(index);
      return true;
    }
    return false;
  }

  bool updateStudent(String id, String name, String course, double gpa) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      _students[index] = Student(id: id, name: name, course: course, gpa: gpa);
      return true;
    }
    return false;
  }

  int getCount() {
    return _students.length;
  }
}
