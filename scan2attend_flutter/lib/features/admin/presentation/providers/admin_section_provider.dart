import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_section_model.dart';
import '../../data/repositories/admin_section_repository_impl.dart';

part 'admin_section_provider.g.dart';

@riverpod
class AdminSectionList extends _$AdminSectionList {
  @override
  Future<List<AdminSectionModel>> build() async {
    final repo = ref.read(adminSectionRepositoryProvider);
    return await repo.getAllSections();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminSectionRepositoryProvider);
      final list = await repo.getAllSections();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
