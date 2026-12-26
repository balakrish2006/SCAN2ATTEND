import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_student_model.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/repositories/admin_student_repository_impl.dart';

part 'admin_student_provider.g.dart';

@riverpod
class AdminCourses extends _$AdminCourses {
  @override
  Future<List<AdminCourseModel>> build() async {
    final repo = ref.read(adminStudentRepositoryProvider);
    return await repo.getAllCourses();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminStudentRepositoryProvider);
      final courses = await repo.getAllCourses();
      state = AsyncValue.data(courses);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
class AdminStudentList extends _$AdminStudentList {
  @override
  Future<List<AdminStudentModel>> build() async {
    final repo = ref.read(adminStudentRepositoryProvider);
    return await repo.getAllStudents();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminStudentRepositoryProvider);
      final students = await repo.getAllStudents();
      state = AsyncValue.data(students);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addStudent(Map<String, dynamic> registerData) async {
    final repo = ref.read(adminStudentRepositoryProvider);
    await repo.registerStudent(registerData);
    await refresh();
  }

  Future<void> updateStudent(int studentId, Map<String, dynamic> updateData) async {
    final repo = ref.read(adminStudentRepositoryProvider);
    final updated = await repo.updateStudent(studentId, updateData);
    
    state = state.whenData((list) {
      return list.map((s) => s.studentId == studentId ? updated : s).toList();
    });
  }

  Future<void> deleteStudent(int studentId) async {
    final repo = ref.read(adminStudentRepositoryProvider);
    await repo.deleteStudent(studentId);
    
    state = state.whenData((list) {
      return list.where((s) => s.studentId != studentId).toList();
    });
  }
}
