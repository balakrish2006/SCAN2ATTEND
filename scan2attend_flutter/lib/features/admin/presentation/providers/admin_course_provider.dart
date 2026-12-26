import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/repositories/admin_course_repository_impl.dart';

part 'admin_course_provider.g.dart';

@riverpod
class AdminCourseList extends _$AdminCourseList {
  @override
  Future<List<AdminCourseModel>> build() async {
    final repo = ref.read(adminCourseRepositoryProvider);
    return await repo.getAllCourses();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminCourseRepositoryProvider);
      final list = await repo.getAllCourses();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createCourse(Map<String, dynamic> data) async {
    final repo = ref.read(adminCourseRepositoryProvider);
    final created = await repo.createCourse(data);
    
    state = state.whenData((list) {
      return [...list, created];
    });
  }

  Future<void> updateCourse(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminCourseRepositoryProvider);
    final updated = await repo.updateCourse(id, data);
    
    state = state.whenData((list) {
      return list.map((c) => c.courseId == id ? updated : c).toList();
    });
  }

  Future<void> deleteCourse(int id) async {
    final repo = ref.read(adminCourseRepositoryProvider);
    await repo.deleteCourse(id);
    
    state = state.whenData((list) {
      return list.where((c) => c.courseId != id).toList();
    });
  }
}
