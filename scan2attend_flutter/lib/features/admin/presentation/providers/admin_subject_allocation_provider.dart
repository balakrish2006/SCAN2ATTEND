import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../faculty/data/models/subject_allocation_model.dart';
import '../../data/repositories/admin_subject_allocation_repository_impl.dart';

part 'admin_subject_allocation_provider.g.dart';

@riverpod
class AdminSubjectAllocationList extends _$AdminSubjectAllocationList {
  @override
  Future<List<SubjectAllocationModel>> build() async {
    final repo = ref.read(adminSubjectAllocationRepositoryProvider);
    return await repo.getAllAllocations();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminSubjectAllocationRepositoryProvider);
      final list = await repo.getAllAllocations();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createAllocation(Map<String, dynamic> data) async {
    final repo = ref.read(adminSubjectAllocationRepositoryProvider);
    final created = await repo.createAllocation(data);
    
    state = state.whenData((list) {
      return [...list, created];
    });
  }

  Future<void> updateAllocation(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminSubjectAllocationRepositoryProvider);
    final updated = await repo.updateAllocation(id, data);
    
    state = state.whenData((list) {
      return list.map((a) => a.allocationId == id ? updated : a).toList();
    });
  }

  Future<void> deleteAllocation(int id) async {
    final repo = ref.read(adminSubjectAllocationRepositoryProvider);
    await repo.deleteAllocation(id);
    
    state = state.whenData((list) {
      return list.where((a) => a.allocationId != id).toList();
    });
  }
}
