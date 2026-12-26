import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_faculty_model.dart';
import '../../data/models/admin_department_model.dart';
import '../../data/repositories/admin_faculty_repository_impl.dart';

part 'admin_faculty_provider.g.dart';

@riverpod
class AdminDepartments extends _$AdminDepartments {
  @override
  Future<List<AdminDepartmentModel>> build() async {
    final repo = ref.read(adminFacultyRepositoryProvider);
    return await repo.getAllDepartments();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminFacultyRepositoryProvider);
      final departments = await repo.getAllDepartments();
      state = AsyncValue.data(departments);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
class AdminFacultyList extends _$AdminFacultyList {
  @override
  Future<List<AdminFacultyModel>> build() async {
    final repo = ref.read(adminFacultyRepositoryProvider);
    return await repo.getAllFaculty();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminFacultyRepositoryProvider);
      final faculty = await repo.getAllFaculty();
      state = AsyncValue.data(faculty);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addFaculty(Map<String, dynamic> registerData) async {
    final repo = ref.read(adminFacultyRepositoryProvider);
    await repo.registerFaculty(registerData);
    await refresh();
  }

  Future<void> updateFaculty(int facultyId, Map<String, dynamic> updateData) async {
    final repo = ref.read(adminFacultyRepositoryProvider);
    final updated = await repo.updateFaculty(facultyId, updateData);
    
    state = state.whenData((list) {
      return list.map((f) => f.facultyId == facultyId ? updated : f).toList();
    });
  }

  Future<void> deleteFaculty(int facultyId) async {
    final repo = ref.read(adminFacultyRepositoryProvider);
    await repo.deleteFaculty(facultyId);
    
    state = state.whenData((list) {
      return list.where((f) => f.facultyId != facultyId).toList();
    });
  }
}
