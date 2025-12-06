import 'dart:io';
import 'dart:math';

class Student {
  String id;
  String name;
  int age;
  String grade;
  int attendance;
  Map<String, double> marks;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.grade,
    this.attendance = 0,
    Map<String, double>? marks,
  }) : marks = marks ?? {};
}

List<Student> students = [];

String generateId() {
  final now = DateTime.now().millisecondsSinceEpoch;
  final rand = Random().nextInt(1000);
  return 'S$now$rand';
}

void addStudent() {
  stdout.write("Enter name: ");
  String name = stdin.readLineSync()!;
  stdout.write("Enter age: ");
  int age = int.parse(stdin.readLineSync()!);
  stdout.write("Enter grade/class: ");
  String grade = stdin.readLineSync()!;

  Student student = Student(id: generateId(), name: name, age: age, grade: grade);
  students.add(student);
  print("Student added successfully!\n");
}

void listStudents() {
  if (students.isEmpty) {
    print("No students found.\n");
    return;
  }
  print("---- All Students ----");
  for (var s in students) {
    double avg = s.marks.isEmpty
        ? 0
        : s.marks.values.reduce((a, b) => a + b) / s.marks.length;
    print(
        "${s.id} | ${s.name} | Age: ${s.age} | Grade: ${s.grade} | Attendance: ${s.attendance} | Avg Marks: ${avg.toStringAsFixed(1)}");
  }
  print("");
}

Student? findStudentById(String id) {
  for (var s in students) {
    if (s.id == id) return s;
  }
  return null;
}

void updateStudent() {
  stdout.write("Enter student ID to update: ");
  String id = stdin.readLineSync()!;
  Student? s = findStudentById(id);
  if (s == null) {
    print("Student not found.\n");
    return;
  }
  stdout.write("Enter new name (leave blank to keep ${s.name}): ");
  String name = stdin.readLineSync()!;
  if (name.isNotEmpty) s.name = name;

  stdout.write("Enter new age (leave blank to keep ${s.age}): ");
  String ageStr = stdin.readLineSync()!;
  if (ageStr.isNotEmpty) s.age = int.parse(ageStr);

  stdout.write("Enter new grade (leave blank to keep ${s.grade}): ");
  String grade = stdin.readLineSync()!;
  if (grade.isNotEmpty) s.grade = grade;

  print("Student updated successfully!\n");
}

void deleteStudent() {
  stdout.write("Enter student ID to delete: ");
  String id = stdin.readLineSync()!;
  Student? s = findStudentById(id);
  if (s == null) {
    print("Student not found.\n");
    return;
  }
  students.remove(s);
  print("Student deleted successfully!\n");
}

void searchStudent() {
  stdout.write("Enter student ID or part of name to search: ");
  String q = stdin.readLineSync()!;
  List<Student> results = students
      .where((s) =>
          s.id.contains(q) || s.name.toLowerCase().contains(q.toLowerCase()))
      .toList();
  if (results.isEmpty) {
    print("No student found.\n");
  } else {
    print("---- Search Results ----");
    for (var s in results) {
      print("${s.id} | ${s.name} | Age: ${s.age} | Grade: ${s.grade}");
    }
    print("");
  }
}

void searchByGrade() {
  stdout.write("Enter grade/class to search: ");
  String g = stdin.readLineSync()!;
  List<Student> results =
      students.where((s) => s.grade.toLowerCase() == g.toLowerCase()).toList();
  if (results.isEmpty) {
    print("No students found in grade $g.\n");
    return;
  }
  print("---- Students in Grade $g ----");
  for (var s in results) {
    print("${s.id} | ${s.name} | Age: ${s.age} | Attendance: ${s.attendance}");
  }
  print("");
}

void markAttendance() {
  stdout.write("Enter student ID to mark attendance: ");
  String id = stdin.readLineSync()!;
  Student? s = findStudentById(id);
  if (s == null) {
    print("Student not found.\n");
    return;
  }
  s.attendance += 1;
  print("Attendance marked. Total days present: ${s.attendance}\n");
}

void showAttendanceReport() {
  if (students.isEmpty) {
    print("No students found.\n");
    return;
  }
  print("---- Attendance Report ----");
  for (var s in students) {
    print("${s.name} | Grade: ${s.grade} | Attendance: ${s.attendance}");
  }
  print("");
}

void addMarks() {
  stdout.write("Enter student ID to add/edit marks: ");
  String id = stdin.readLineSync()!;
  Student? s = findStudentById(id);
  if (s == null) {
    print("Student not found.\n");
    return;
  }

  while (true) {
    stdout.write("Enter subject name (or leave blank to stop): ");
    String subject = stdin.readLineSync()!;
    if (subject.isEmpty) break;
    stdout.write("Enter marks for $subject: ");
    double mark = double.parse(stdin.readLineSync()!);
    s.marks[subject] = mark;
    print("Marks saved.\n");
  }
}

void main() {
  while (true) {
    print("""
--- Student Management System ---
1) Add Student
2) List Students
3) Update Student
4) Delete Student
5) Search Student
6) Search by Grade/Class
7) Mark Attendance
8) Attendance Report
9) Add/Edit Marks
10) Exit
""");
    stdout.write("Choose option: ");
    String choice = stdin.readLineSync()!;
    switch (choice) {
      case '1':
        addStudent();
        break;
      case '2':
        listStudents();
        break;
      case '3':
        updateStudent();
        break;
      case '4':
        deleteStudent();
        break;
      case '5':
        searchStudent();
        break;
      case '6':
        searchByGrade();
        break;
      case '7':
        markAttendance();
        break;
      case '8':
        showAttendanceReport();
        break;
      case '9':
        addMarks();
        break;
      case '10':
        print("Bye!");
        return;
      default:
        print("Invalid choice.\n");
    }
  }
}
