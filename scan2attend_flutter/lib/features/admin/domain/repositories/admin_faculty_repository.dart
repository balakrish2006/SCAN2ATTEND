import '../../data/models/admin_faculty_model.dart';
import '../../data/models/admin_department_model.dart';

abstract class AdminFacultyRepository {
  Future<List<AdminFacultyModel>> getAllFaculty();
  Future<AdminFacultyModel> getFacultyById(int facultyId);
  Future<void> registerFaculty(Map<String, dynamic> registerData);
  Future<AdminFacultyModel> updateFaculty(int facultyId, Map<String, dynamic> updateData);
  Future<void> deleteFaculty(int facultyId);
  Future<List<AdminDepartmentModel>> getAllDepartments();
}
