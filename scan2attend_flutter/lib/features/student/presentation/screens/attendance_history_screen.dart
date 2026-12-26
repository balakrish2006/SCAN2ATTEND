import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../providers/attendance_history_provider.dart';
import '../../data/models/attendance_response.dart';

class AttendanceHistoryScreen extends ConsumerStatefulWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  ConsumerState<AttendanceHistoryScreen> createState() => _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState extends ConsumerState<AttendanceHistoryScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(attendanceHistoryProvider.notifier).fetchHistory();
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100) {
      ref.read(attendanceHistoryProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyState = ref.watch(attendanceHistoryProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance History'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // 1. Filter Pills Row
          _buildFilterPills(ref, historyState.statusFilter, isDark),
          const SizedBox(height: AppSpacing.sm),

          // 2. History List View
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(attendanceHistoryProvider.notifier).fetchHistory(),
              child: _buildListContent(historyState, isDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPills(WidgetRef ref, String? selectedFilter, bool isDark) {
    final filters = ['ALL', 'PRESENT', 'ABSENT', 'EXCUSED'];
    
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = (selectedFilter ?? 'ALL').toUpperCase() == filter;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: ChoiceChip(
              label: Text(
                filter,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected
                      ? (isDark ? AppColors.bgDark : Colors.white)
                      : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                ),
              ),
              selected: isSelected,
              onSelected: (_) {
                ref.read(attendanceHistoryProvider.notifier).setFilter(filter == 'ALL' ? null : filter);
              },
              selectedColor: isDark ? AppColors.primaryDark : AppColors.primary,
              backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isSelected
                      ? Colors.transparent
                      : (isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildListContent(AttendanceHistoryState state, bool isDark) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.allRecords.isEmpty) {
      return _buildErrorState(state.errorMessage!);
    }

    final records = state.filteredRecords;

    if (records.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: records.length + (state.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == records.length) {
          return const Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final record = records[index];
        return _buildHistoryCard(context, record, isDark);
      },
    );
  }

  Widget _buildHistoryCard(BuildContext context, AttendanceResponseModel record, bool isDark) {
    final statusUpper = record.status.toUpperCase();
    final isPresent = statusUpper == 'PRESENT';
    final isExcused = statusUpper == 'EXCUSED';

    final bg = isPresent
        ? (isDark ? AppColors.presentBgDark : AppColors.presentBgLight)
        : (isExcused
            ? (isDark ? AppColors.excusedBgDark : AppColors.excusedBgLight)
            : (isDark ? AppColors.absentBgDark : AppColors.absentBgLight));
    final text = isPresent
        ? (isDark ? AppColors.presentTextDark : AppColors.presentTextLight)
        : (isExcused
            ? (isDark ? AppColors.excusedTextDark : AppColors.excusedTextLight)
            : (isDark ? AppColors.absentTextDark : AppColors.absentTextLight));

    // Parse date-time format for display
    String dateStr = record.attendanceTime;
    if (dateStr.length >= 10) {
      dateStr = dateStr.substring(0, 10);
    }
    String timeStr = '';
    if (record.attendanceTime.length >= 16) {
      timeStr = record.attendanceTime.substring(11, 16);
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.subjectName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Faculty: ${record.facultyName}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 12,
                        color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        dateStr,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                            ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Icon(
                        Icons.access_time_rounded,
                        size: 12,
                        color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        timeStr,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                            ),
                      ),
                    ],
                  ),
                  if (record.remark != null && record.remark!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Remark: ${record.remark}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: Colors.amber[700],
                          ),
                    ),
                  ],
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                statusUpper,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_toggle_off_rounded,
              color: Colors.grey[400],
              size: 64,
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'No Attendance Records',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Check-in records will appear here once you scan QR codes.',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.redAccent,
              size: 48,
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Error Loading History',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              error,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(
              onPressed: () => ref.read(attendanceHistoryProvider.notifier).fetchHistory(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
