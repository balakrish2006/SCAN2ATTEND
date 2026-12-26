import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_subject_model.dart';
import '../../data/repositories/admin_subject_repository_impl.dart';


part 'admin_subject_provider.g.dart';

@riverpod
class AdminSubjectList extends _$AdminSubjectList {
  @override
  Future<List<AdminSubjectModel>> build() async {
    final repo = ref.read(adminSubjectRepositoryProvider);
    return await repo.getAllSubjects();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminSubjectRepositoryProvider);
      final list = await repo.getAllSubjects();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createSubject(Map<String, dynamic> data) async {
    final repo = ref.read(adminSubjectRepositoryProvider);
    final created = await repo.createSubject(data);
    
    state = state.whenData((list) {
      return [...list, created];
    });
  }

  Future<void> updateSubject(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminSubjectRepositoryProvider);
    final updated = await repo.updateSubject(id, data);
    
    state = state.whenData((list) {
      return list.map((s) => s.subjectId == id ? updated : s).toList();
    });
  }

  Future<void> deleteSubject(int id) async {
    final repo = ref.read(adminSubjectRepositoryProvider);
    await repo.deleteSubject(id);
    
    state = state.whenData((list) {
      return list.where((s) => s.subjectId != id).toList();
    });
  }
}
