import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_semester_model.dart';
import '../../data/repositories/admin_semester_repository_impl.dart';

part 'admin_semester_provider.g.dart';

@riverpod
class AdminSemesterList extends _$AdminSemesterList {
  @override
  Future<List<AdminSemesterModel>> build() async {
    final repo = ref.read(adminSemesterRepositoryProvider);
    return await repo.getAllSemesters();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminSemesterRepositoryProvider);
      final list = await repo.getAllSemesters();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createSemester(Map<String, dynamic> data) async {
    final repo = ref.read(adminSemesterRepositoryProvider);
    final created = await repo.createSemester(data);
    
    state = state.whenData((list) {
      return [...list, created];
    });
  }

  Future<void> updateSemester(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminSemesterRepositoryProvider);
    final updated = await repo.updateSemester(id, data);
    
    state = state.whenData((list) {
      return list.map((e) => e.semesterId == id ? updated : e).toList();
    });
  }

  Future<void> deleteSemester(int id) async {
    final repo = ref.read(adminSemesterRepositoryProvider);
    await repo.deleteSemester(id);
    
    state = state.whenData((list) {
      return list.where((e) => e.semesterId != id).toList();
    });
  }
}
