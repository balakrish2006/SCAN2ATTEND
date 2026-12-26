import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/admin_dashboard_model.dart';
import '../../data/repositories/admin_repository_impl.dart';

part 'admin_dashboard_provider.g.dart';

@riverpod
class AdminDashboard extends _$AdminDashboard {
  @override
  AsyncValue<AdminDashboardModel> build() {
    fetchDashboard();
    return const AsyncValue.loading();
  }

  Future<void> fetchDashboard() async {
    try {
      final repository = ref.read(adminRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> refresh() async {
    try {
      final repository = ref.read(adminRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
