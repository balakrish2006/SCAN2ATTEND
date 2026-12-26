import '../../data/models/admin_subject_model.dart';
import '../../data/models/admin_semester_model.dart';

abstract class AdminSubjectRepository {
  Future<List<AdminSubjectModel>> getAllSubjects();
  Future<AdminSubjectModel> getSubjectById(int subjectId);
  Future<AdminSubjectModel> createSubject(Map<String, dynamic> data);
  Future<AdminSubjectModel> updateSubject(int subjectId, Map<String, dynamic> data);
  Future<void> deleteSubject(int subjectId);
  Future<List<AdminSemesterModel>> getAllSemesters();
}
