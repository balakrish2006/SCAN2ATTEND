import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/student_dashboard_model.dart';
import '../../data/models/student_response.dart';
import '../../data/repositories/student_repository_impl.dart';

part 'student_dashboard_provider.g.dart';

@riverpod
class StudentDashboard extends _$StudentDashboard {
  @override
  AsyncValue<StudentDashboardModel> build() {
    fetchDashboard();
    return const AsyncValue.loading();
  }

  Future<void> fetchDashboard() async {
    try {
      final repository = ref.read(studentRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> refresh() async {
    // Keep showing previous data while loading in background
    try {
      final repository = ref.read(studentRepositoryProvider);
      final dashboard = await repository.getDashboard();
      state = AsyncValue.data(dashboard);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

@riverpod
Future<StudentResponseModel> studentProfile(StudentProfileRef ref) {
  return ref.watch(studentRepositoryProvider).getStudentProfile();
}

