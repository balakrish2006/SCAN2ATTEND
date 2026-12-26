import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_department_model.dart';
import '../../data/repositories/admin_department_repository_impl.dart';

part 'admin_department_provider.g.dart';

@riverpod
class AdminDepartmentList extends _$AdminDepartmentList {
  @override
  Future<List<AdminDepartmentModel>> build() async {
    final repo = ref.read(adminDepartmentRepositoryProvider);
    return await repo.getAllDepartments();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminDepartmentRepositoryProvider);
      final list = await repo.getAllDepartments();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createDepartment(Map<String, dynamic> data) async {
    final repo = ref.read(adminDepartmentRepositoryProvider);
    final created = await repo.createDepartment(data);
    
    state = state.whenData((list) {
      return [...list, created];
    });
  }

  Future<void> updateDepartment(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminDepartmentRepositoryProvider);
    final updated = await repo.updateDepartment(id, data);
    
    state = state.whenData((list) {
      return list.map((d) => d.departmentId == id ? updated : d).toList();
    });
  }

  Future<void> deleteDepartment(int id) async {
    final repo = ref.read(adminDepartmentRepositoryProvider);
    await repo.deleteDepartment(id);
    
    state = state.whenData((list) {
      return list.where((d) => d.departmentId != id).toList();
    });
  }
}
