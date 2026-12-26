import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/feedback/app_badge.dart';
import '../../../../shared/widgets/layout/app_section_header.dart';
import '../providers/faculty_dashboard_provider.dart';
import '../providers/faculty_session_provider.dart';
import '../../data/models/faculty_dashboard_model.dart';
import '../../data/models/attendance_session_model.dart';
import '../../../notifications/presentation/widgets/notification_badge_widget.dart';

class FacultyDashboardScreen extends ConsumerWidget {
  const FacultyDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(facultyDashboardProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SCAN2ATTEND'),
        actions: [
          const NotificationBadgeWidget(),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(RoutePaths.facultyProfile),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(facultyDashboardProvider.notifier).refresh(),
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
    FacultyDashboardModel dashboard,
    bool isDark,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        // 1. Header Faculty Info
        _buildHeader(context, dashboard.profile, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 2. Start Attendance Primary Action Button
        _buildStartAttendanceAction(context),
        const SizedBox(height: AppSpacing.lg),

        // 3. Active Attendance Session
        if (dashboard.activeSession != null) ...[
          _buildActiveSessionCard(context, ref, dashboard.activeSession!, isDark),
          const SizedBox(height: AppSpacing.lg),
        ],

        // 4. Statistics
        _buildStatsSection(context, dashboard.statistics, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 5. Today's Classes
        _buildTodayClassesSection(context, dashboard.today, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 6. Upcoming Classes
        if (dashboard.upcomingClasses.isNotEmpty) ...[
          _buildUpcomingSection(context, dashboard.upcomingClasses, isDark),
          const SizedBox(height: AppSpacing.lg),
        ],

        // 7. Recent Sessions
        _buildRecentSessionsSection(context, dashboard.recentAttendanceSessions, isDark),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, FacultyProfileSummaryModel profile, bool isDark) {
    final initials = profile.facultyName.isNotEmpty
        ? profile.facultyName
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase()
        : 'F';

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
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
                    'Good morning,',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                  Text(
                    profile.facultyName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${profile.designation} • ${profile.departmentName}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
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

  Widget _buildStartAttendanceAction(BuildContext context) {
    return AppCard(
      child: InkWell(
        onTap: () => context.push(RoutePaths.facultyCreateSession),
        borderRadius: AppRadius.card,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: AppRadius.card,
                ),
                child: Icon(
                  Icons.qr_code_scanner,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 32,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Start Attendance',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Generate QR code to take attendance',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveSessionCard(
    BuildContext context,
    WidgetRef ref,
    FacultyActiveSessionModel session,
    bool isDark,
  ) {
    return AppCard(
      child: Container(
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
                  'ACTIVE SESSION',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.activeTextDark : AppColors.activeTextLight,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                AppBadge(
                  type: AppStatusType.present,
                  customLabel: '${session.remainingMinutes}m left',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              session.subjectName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              '${session.subjectCode} • ${session.sectionName}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${session.presentStudents} / ${session.totalStudents}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      'Students Joined',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        // Navigate to Active Session detail which shows the QR code
                        context.push(RoutePaths.facultyActiveSession);
                      },
                      child: const Text('View QR'),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppButton(
                      text: 'Close',
                      onPressed: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Close Session'),
                            content: const Text('Are you sure you want to end this attendance session? Students will no longer be able to scan.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        );

                        if (confirm == true) {
                          await ref.read(facultySessionProvider.notifier).closeSession(session.sessionId);
                        }
                      },
                      style: AppButtonStyle.primary,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, FacultyStatisticsModel stats, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Overview Statistics'),
        const SizedBox(height: AppSpacing.sm),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.4,
          children: [
            AppStatCard(
              title: 'Total Subjects',
              value: stats.totalSubjects.toString(),
              icon: Icons.menu_book,
            ),
            AppStatCard(
              title: 'Total Sessions',
              value: stats.totalSessions.toString(),
              icon: Icons.history,
            ),
            AppStatCard(
              title: 'Classes This Week',
              value: stats.classesThisWeek.toString(),
              icon: Icons.calendar_today,
            ),
            AppStatCard(
              title: 'Avg Attendance',
              value: '${stats.averageAttendancePercentage.toStringAsFixed(1)}%',
              icon: Icons.people,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTodayClassesSection(BuildContext context, FacultyTodayDashboardModel today, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: "Today's Schedule"),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildTodayMetric(context, today.totalClasses.toString(), 'Scheduled'),
                    _buildTodayMetric(context, today.completedClasses.toString(), 'Completed'),
                    _buildTodayMetric(context, today.remainingClasses.toString(), 'Remaining'),
                  ],
                ),
                if (today.totalClasses == 0) ...[
                  const Divider(height: AppSpacing.xl),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(Icons.event_note, color: Colors.grey, size: 36),
                          SizedBox(height: AppSpacing.xs),
                          Text(
                            'No classes scheduled for today',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTodayMetric(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
      ],
    );
  }

  Widget _buildUpcomingSection(
    BuildContext context,
    List<FacultyUpcomingClassModel> classes,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Upcoming Classes'),
        const SizedBox(height: AppSpacing.sm),
        ...classes.map((cls) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.schedule),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cls.subjectName,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '${cls.subjectCode} • Section ${cls.sectionName}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            cls.startTime.substring(0, 5),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            cls.room ?? 'N/A',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.outline,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildRecentSessionsSection(
    BuildContext context,
    List<AttendanceSessionModel> sessions,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Recent Sessions'),
        const SizedBox(height: AppSpacing.sm),
        if (sessions.isEmpty)
          const AppCard(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Center(
                child: Text(
                  'No recent sessions recorded',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          )
        else
          ...sessions.take(5).map((session) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: AppCard(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          color: session.status == 'OPEN' ? Colors.green : Colors.grey,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                session.subjectName,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${session.sessionDate} • ${session.startTime.substring(0, 5)} - ${session.endTime.substring(0, 5)}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppBadge(
                          type: session.status == 'OPEN'
                              ? AppStatusType.present
                              : AppStatusType.absent,
                          customLabel: session.status,
                        ),
                      ],
                    ),
                  ),
                ),
              )),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context, WidgetRef ref, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'An error occurred',
              style: Theme.of(context).textTheme.titleLarge,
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
              onPressed: () => ref.read(facultyDashboardProvider.notifier).fetchDashboard(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
