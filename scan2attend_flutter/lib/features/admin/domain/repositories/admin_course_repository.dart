import '../../data/models/admin_course_model.dart';

abstract class AdminCourseRepository {
  Future<List<AdminCourseModel>> getAllCourses();
  Future<AdminCourseModel> getCourseById(int courseId);
  Future<AdminCourseModel> createCourse(Map<String, dynamic> data);
  Future<AdminCourseModel> updateCourse(int courseId, Map<String, dynamic> data);
  Future<void> deleteCourse(int courseId);
}
