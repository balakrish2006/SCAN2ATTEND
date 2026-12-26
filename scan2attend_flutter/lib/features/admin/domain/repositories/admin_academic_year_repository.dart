import '../../data/models/admin_academic_year_model.dart';

abstract class AdminAcademicYearRepository {
  Future<List<AdminAcademicYearModel>> getAllAcademicYears();
  Future<AdminAcademicYearModel> getAcademicYearById(int academicYearId);
  Future<AdminAcademicYearModel> createAcademicYear(Map<String, dynamic> data);
  Future<AdminAcademicYearModel> updateAcademicYear(int academicYearId, Map<String, dynamic> data);
  Future<void> deleteAcademicYear(int academicYearId);
}
