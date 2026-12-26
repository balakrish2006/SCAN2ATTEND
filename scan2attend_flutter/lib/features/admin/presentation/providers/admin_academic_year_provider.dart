import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_academic_year_model.dart';
import '../../data/repositories/admin_academic_year_repository_impl.dart';

part 'admin_academic_year_provider.g.dart';

@riverpod
class AdminAcademicYearList extends _$AdminAcademicYearList {
  @override
  Future<List<AdminAcademicYearModel>> build() async {
    final repo = ref.read(adminAcademicYearRepositoryProvider);
    return await repo.getAllAcademicYears();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(adminAcademicYearRepositoryProvider);
      final list = await repo.getAllAcademicYears();
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createAcademicYear(Map<String, dynamic> data) async {
    final repo = ref.read(adminAcademicYearRepositoryProvider);
    final created = await repo.createAcademicYear(data);
    
    state = state.whenData((list) {
      final isCurrent = data['isCurrent'] == true;
      if (isCurrent) {
        return [...list.map((e) => e.copyWith(isCurrent: false)), created];
      }
      return [...list, created];
    });
  }

  Future<void> updateAcademicYear(int id, Map<String, dynamic> data) async {
    final repo = ref.read(adminAcademicYearRepositoryProvider);
    final updated = await repo.updateAcademicYear(id, data);
    
    state = state.whenData((list) {
      final isCurrent = data['isCurrent'] == true;
      return list.map((e) {
        if (e.academicYearId == id) {
          return updated;
        } else if (isCurrent) {
          return e.copyWith(isCurrent: false);
        }
        return e;
      }).toList();
    });
  }

  Future<void> deleteAcademicYear(int id) async {
    final repo = ref.read(adminAcademicYearRepositoryProvider);
    await repo.deleteAcademicYear(id);
    
    state = state.whenData((list) {
      return list.where((e) => e.academicYearId != id).toList();
    });
  }
}
