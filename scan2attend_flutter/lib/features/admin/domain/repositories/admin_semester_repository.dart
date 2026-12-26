import '../../data/models/admin_semester_model.dart';

abstract class AdminSemesterRepository {
  Future<List<AdminSemesterModel>> getAllSemesters();
  Future<AdminSemesterModel> getSemesterById(int semesterId);
  Future<AdminSemesterModel> createSemester(Map<String, dynamic> data);
  Future<AdminSemesterModel> updateSemester(int semesterId, Map<String, dynamic> data);
  Future<void> deleteSemester(int semesterId);
}
