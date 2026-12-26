import '../../data/models/admin_department_model.dart';

abstract class AdminDepartmentRepository {
  Future<List<AdminDepartmentModel>> getAllDepartments();
  Future<AdminDepartmentModel> getDepartmentById(int departmentId);
  Future<AdminDepartmentModel> createDepartment(Map<String, dynamic> data);
  Future<AdminDepartmentModel> updateDepartment(int departmentId, Map<String, dynamic> data);
  Future<void> deleteDepartment(int departmentId);
}
