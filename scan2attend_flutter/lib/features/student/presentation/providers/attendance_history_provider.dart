import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/attendance_response.dart';
import '../../data/repositories/student_repository_impl.dart';

part 'attendance_history_provider.freezed.dart';
part 'attendance_history_provider.g.dart';

@freezed
class AttendanceHistoryState with _$AttendanceHistoryState {
  const factory AttendanceHistoryState({
    @Default([]) List<AttendanceResponseModel> allRecords,
    @Default([]) List<AttendanceResponseModel> filteredRecords,
    @Default(0) int page,
    @Default(10) int size,
    @Default(false) bool hasReachedMax,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? statusFilter, // PRESENT, ABSENT, EXCUSED
    String? errorMessage,
  }) = _AttendanceHistoryState;
}

@riverpod
class AttendanceHistory extends _$AttendanceHistory {
  @override
  AttendanceHistoryState build() {
    return const AttendanceHistoryState();
  }

  List<AttendanceResponseModel> _applyFilter(List<AttendanceResponseModel> records, String? filter) {
    if (filter == null || filter.isEmpty || filter == 'ALL') {
      return records;
    }
    return records.where((r) => r.status.toUpperCase() == filter.toUpperCase()).toList();
  }

  Future<void> fetchHistory() async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      page: 0,
      hasReachedMax: false,
    );

    try {
      final repository = ref.read(studentRepositoryProvider);
      final pageData = await repository.getAttendanceHistory(page: 0, size: state.size);
      
      final records = pageData.content;
      state = state.copyWith(
        isLoading: false,
        allRecords: records,
        filteredRecords: _applyFilter(records, state.statusFilter),
        hasReachedMax: pageData.last,
        page: 0,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> fetchNextPage() async {
    if (state.hasReachedMax || state.isLoadingMore || state.isLoading) return;

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final repository = ref.read(studentRepositoryProvider);
      final nextPage = state.page + 1;
      final pageData = await repository.getAttendanceHistory(page: nextPage, size: state.size);

      final newRecords = pageData.content;
      final allRecords = [...state.allRecords, ...newRecords];

      state = state.copyWith(
        isLoadingMore: false,
        allRecords: allRecords,
        filteredRecords: _applyFilter(allRecords, state.statusFilter),
        hasReachedMax: pageData.last,
        page: nextPage,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: e.toString(),
      );
    }
  }

  void setFilter(String? filter) {
    state = state.copyWith(
      statusFilter: filter,
      filteredRecords: _applyFilter(state.allRecords, filter),
    );
  }
}
