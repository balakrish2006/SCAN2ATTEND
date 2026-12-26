import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/faculty_dashboard_model.dart';
import '../../data/repositories/faculty_repository_impl.dart';

part 'faculty_dashboard_provider.g.dart';

@riverpod
class FacultyDashboard extends _$FacultyDashboard {
  @override
  AsyncValue<FacultyDashboardModel> build() {
    fetchDashboard();
    return const AsyncValue.loading();
  }

  Future<void> fetchDashboard() async {
    try {
      final repository = ref.read(facultyRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> refresh() async {
    try {
      final repository = ref.read(facultyRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
