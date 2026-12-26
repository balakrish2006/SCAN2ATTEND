import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/attendance_session_model.dart';
import '../../data/models/subject_allocation_model.dart';
import '../../data/models/create_session_request.dart';
import '../../data/repositories/faculty_repository_impl.dart';
import 'faculty_dashboard_provider.dart';

part 'faculty_session_provider.freezed.dart';
part 'faculty_session_provider.g.dart';

@freezed
class FacultySessionState with _$FacultySessionState {
  const factory FacultySessionState.idle() = _Idle;
  const factory FacultySessionState.creating() = _Creating;
  const factory FacultySessionState.success(AttendanceSessionModel session) = _Success;
  const factory FacultySessionState.failure(String errorMessage) = _Failure;
}

@riverpod
class FacultySession extends _$FacultySession {
  @override
  FacultySessionState build() {
    return const FacultySessionState.idle();
  }

  void reset() {
    state = const FacultySessionState.idle();
  }

  Future<void> createSession(int allocationId, int durationMinutes) async {
    state = const FacultySessionState.creating();
    try {
      final repository = ref.read(facultyRepositoryProvider);
      
      final now = DateTime.now();
      final end = now.add(Duration(minutes: durationMinutes));

      final sessionDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
      final startTime = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
      final endTime = "${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}:${end.second.toString().padLeft(2, '0')}";

      final request = CreateSessionRequestModel(
        allocationId: allocationId,
        sessionDate: sessionDate,
        startTime: startTime,
        endTime: endTime,
      );

      final session = await repository.createSession(request);
      state = FacultySessionState.success(session);
      
      // Auto-refresh the faculty dashboard to reflect the new active session
      await ref.read(facultyDashboardProvider.notifier).refresh();
    } catch (e) {
      final errorMsg = e.toString()
          .replaceFirst('Exception: ', '')
          .replaceFirst('ValidationException: ', '')
          .replaceFirst('NetworkException: ', '')
          .replaceFirst('ServerException: ', '');
      state = FacultySessionState.failure(errorMsg);
    }
  }

  Future<void> closeSession(int sessionId) async {
    try {
      final repository = ref.read(facultyRepositoryProvider);
      await repository.closeSession(sessionId);
      
      // Clear the current success state to idle
      state = const FacultySessionState.idle();
      
      // Auto-refresh the faculty dashboard to show closed status
      await ref.read(facultyDashboardProvider.notifier).refresh();
    } catch (e) {
      // Allow dashboard check to update its status or handle error gracefully in UI
      await ref.read(facultyDashboardProvider.notifier).refresh();
    }
  }
}

@riverpod
Future<List<SubjectAllocationModel>> activeAllocations(ActiveAllocationsRef ref) {
  return ref.watch(facultyRepositoryProvider).getActiveAllocations();
}
