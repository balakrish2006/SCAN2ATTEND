import '../../data/models/admin_student_model.dart';
import '../../data/models/admin_course_model.dart';

abstract class AdminStudentRepository {
  Future<List<AdminStudentModel>> getAllStudents();
  Future<AdminStudentModel> getStudentById(int studentId);
  Future<AdminStudentModel> getStudentByRegisterNumber(String registerNumber);
  Future<void> registerStudent(Map<String, dynamic> registerData);
  Future<AdminStudentModel> updateStudent(int studentId, Map<String, dynamic> updateData);
  Future<void> deleteStudent(int studentId);
  Future<List<AdminCourseModel>> getAllCourses();
}
