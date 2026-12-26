import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/student_dashboard_provider.dart';
import '../../data/models/student_dashboard_model.dart';
import '../../../notifications/presentation/widgets/notification_badge_widget.dart';

class StudentDashboardScreen extends ConsumerWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(studentDashboardProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SCAN2ATTEND'),
        actions: [
          const NotificationBadgeWidget(),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push(RoutePaths.studentProfile),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(studentDashboardProvider.notifier).refresh(),
        child: dashboardState.when(
          data: (dashboard) => _buildDashboardContent(context, ref, dashboard, isDark),
          error: (err, _) => _buildErrorState(context, ref, err.toString()),
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    WidgetRef ref,
    StudentDashboardModel dashboard,
    bool isDark,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        // 1. Header Student Info
        _buildHeader(context, dashboard.profile, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 2. Active QR Session Banner
        if (dashboard.activeSession != null) ...[
          _buildActiveSessionBanner(context, dashboard.activeSession!, isDark),
          const SizedBox(height: AppSpacing.lg),
        ],

        // 3. Stats section
        _buildStatsSection(context, dashboard.statistics, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 4. Quick Actions
        _buildQuickActions(context),
        const SizedBox(height: AppSpacing.xl),

        // 5. Today's Classes / Schedule
        _buildScheduleSection(context, dashboard.todayClasses, isDark),
        const SizedBox(height: AppSpacing.xl),

        // 6. Recent Attendance Logs
        _buildRecentLogsSection(context, dashboard.recentAttendance, isDark),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, StudentInfoModel profile, bool isDark) {
    final initials = profile.studentName.isNotEmpty
        ? profile.studentName
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase()
        : 'S';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: isDark ? AppColors.primaryDark.withValues(alpha: 0.2) : AppColors.primary.withValues(alpha: 0.1),
            child: Text(
              initials,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.primaryDark : AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.studentName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  profile.registerNumber,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${profile.course} • Section ${profile.section}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveSessionBanner(
    BuildContext context,
    ActiveQRSessionModel session,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.activeBgDark : AppColors.activeBgLight,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: isDark ? AppColors.activeTextDark.withValues(alpha: 0.3) : AppColors.activeTextLight.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.sensors_rounded,
                color: isDark ? AppColors.activeTextDark : AppColors.activeTextLight,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'ACTIVE ATTENDANCE SESSION',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.activeTextDark : AppColors.activeTextLight,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            session.subject,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
          ),
          Text(
            'Faculty: ${session.faculty}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            text: 'Scan Faculty QR to Check-In',
            onPressed: session.canScan ? () => context.push(RoutePaths.studentScan) : null,
            style: AppButtonStyle.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(
    BuildContext context,
    AttendanceSummaryModel stats,
    bool isDark,
  ) {
    final pct = stats.overallAttendancePercentage;
    final isCritical = pct < 75.0;

    final badgeBg = isCritical
        ? (isDark ? AppColors.absentBgDark : AppColors.absentBgLight)
        : (isDark ? AppColors.presentBgDark : AppColors.presentBgLight);
    final badgeText = isCritical
        ? (isDark ? AppColors.absentTextDark : AppColors.absentTextLight)
        : (isDark ? AppColors.presentTextDark : AppColors.presentTextLight);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Attendance Health',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.lg,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                  borderRadius: AppRadius.card,
                  border: Border.all(
                    color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${pct.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: isCritical
                                ? (isDark ? AppColors.absentTextDark : AppColors.absentTextLight)
                                : (isDark ? AppColors.presentTextDark : AppColors.presentTextLight),
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        stats.attendanceStatus.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: badgeText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  _buildStatRow(
                    context,
                    label: 'Classes Attended',
                    value: '${stats.classesAttended}/${stats.totalClasses}',
                    icon: Icons.check_circle_outline,
                    color: isDark ? AppColors.presentTextDark : AppColors.presentTextLight,
                    isDark: isDark,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _buildStatRow(
                    context,
                    label: 'Classes Missed',
                    value: '${stats.absentCount}',
                    icon: Icons.cancel_outlined,
                    color: isDark ? AppColors.absentTextDark : AppColors.absentTextLight,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatRow(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton(
          context,
          icon: Icons.qr_code_scanner,
          label: 'Scan QR',
          onTap: () => context.push(RoutePaths.studentScan),
        ),
        _buildActionButton(
          context,
          icon: Icons.history,
          label: 'History',
          onTap: () => context.push(RoutePaths.studentHistory),
        ),
        _buildActionButton(
          context,
          icon: Icons.person_outline,
          label: 'Profile',
          onTap: () => context.push(RoutePaths.studentProfile),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.card,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: AppRadius.card,
          border: Border.all(
            color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isDark ? AppColors.primaryDark : AppColors.primary,
              size: 28,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleSection(
    BuildContext context,
    List<TodayClassModel> classes,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Today\'s Schedule',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (classes.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: AppRadius.card,
              border: Border.all(
                color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
              ),
            ),
            child: Text(
              'No classes scheduled for today',
              style: TextStyle(
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
          )
        else
          ...classes.map((cls) => _buildScheduleCard(context, cls, isDark)),
      ],
    );
  }

  Widget _buildScheduleCard(BuildContext context, TodayClassModel cls, bool isDark) {
    final isOngoing = cls.status.toUpperCase() == 'ONGOING';
    final ongoingBg = isDark ? AppColors.activeBgDark : AppColors.activeBgLight;
    final ongoingText = isDark ? AppColors.activeTextDark : AppColors.activeTextLight;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.card,
        side: BorderSide(
          color: isOngoing
              ? (isDark ? AppColors.activeTextDark : AppColors.activeTextLight)
              : (isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight),
          width: isOngoing ? 1.5 : 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          cls.subject,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      if (isOngoing)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: ongoingBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'LIVE',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: ongoingText,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Faculty: ${cls.facultyName}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Time: ${cls.startTime} - ${cls.endTime} • Room: ${cls.room}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark ? AppColors.outlineDark : AppColors.textSecondaryLight,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentLogsSection(
    BuildContext context,
    List<RecentAttendanceModel> logs,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Attendance Logs',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton(
              onPressed: () => context.push(RoutePaths.studentHistory),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        if (logs.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: AppRadius.card,
              border: Border.all(
                color: isDark ? AppColors.outlineVariantDark : AppColors.outlineVariantLight,
              ),
            ),
            child: Text(
              'No attendance marked yet',
              style: TextStyle(
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
          )
        else
          ...logs.map((log) => _buildRecentLogTile(context, log, isDark)),
      ],
    );
  }

  Widget _buildRecentLogTile(
    BuildContext context,
    RecentAttendanceModel logItem,
    bool isDark,
  ) {
    final statusUpper = logItem.status.toUpperCase();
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
                    logItem.subject,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Date: ${logItem.date} • Faculty: ${logItem.faculty}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                  ),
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

  Widget _buildErrorState(BuildContext context, WidgetRef ref, String error) {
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
            Text(
              'Error Loading Dashboard',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              error,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(studentDashboardProvider.notifier).fetchDashboard(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
