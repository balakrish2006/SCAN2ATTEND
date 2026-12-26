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
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/admin_dashboard_provider.dart';
import '../../data/models/admin_dashboard_model.dart';
import '../../../notifications/presentation/widgets/notification_badge_widget.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint('=== AdminDashboardScreen Build Started ===');
    final dashboardState = ref.watch(adminDashboardProvider);
    debugPrint('=== AdminDashboardScreen state watched: ${dashboardState.runtimeType} ===');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ADMIN CONSOLE'),
        actions: [
          const NotificationBadgeWidget(),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authNotifierProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(adminDashboardProvider.notifier).refresh(),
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
    AdminDashboardModel dashboard,
    bool isDark,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        // 1. Admin Profile summary header
        _buildProfileHeader(context, dashboard.profile, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 2. Summary Grid (Dynamic from DTO list)
        _buildSummaryCardsGrid(context, dashboard.summaryCards, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 3. Today's Attendance summary
        _buildTodaySummarySection(context, dashboard.todaySummary, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 4. Quick Actions Grid
        _buildQuickActionsSection(context, dashboard.quickActions, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 5. Active QR Sessions
        _buildActiveSessionsSection(context, dashboard.activeSessions, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 6. Custom Analytics Charts
        _buildAnalyticsSection(context, dashboard.analytics, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 7. Department Statistics
        _buildDepartmentStatsSection(context, dashboard.departments, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 8. Faculty Overview
        _buildFacultyOverviewSection(context, dashboard.facultyOverview, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 9. Student Overview details
        _buildStudentOverviewSection(context, dashboard.studentOverview, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 10. Recent Activity Log
        _buildRecentActivitiesSection(context, dashboard.recentActivities, isDark),
        const SizedBox(height: AppSpacing.lg),

        // 11. System Information Details
        _buildSystemInfoSection(context, dashboard.systemInfo, isDark),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    AdminInfoModel profile,
    bool isDark,
  ) {
    final initials = profile.adminName.isNotEmpty
        ? profile.adminName
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase()
        : 'AD';

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: isDark
                  ? AppColors.primaryDark.withValues(alpha: 0.2)
                  : AppColors.primary.withValues(alpha: 0.1),
              child: Text(
                initials,
                style: TextStyle(
                  fontSize: 20,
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
                    profile.adminName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    '${profile.role} • ${profile.department}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.email,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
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

  Widget _buildSummaryCardsGrid(
    BuildContext context,
    List<AdminSummaryCardModel> cards,
    bool isDark,
  ) {
    IconData getIcon(String iconName) {
      switch (iconName) {
        case 'people':
          return Icons.people;
        case 'badge':
          return Icons.badge;
        case 'domain':
          return Icons.domain;
        case 'book':
          return Icons.book;
        case 'qr_code_scanner':
          return Icons.qr_code_scanner;
        case 'trending_up':
          return Icons.trending_up;
        default:
          return Icons.analytics;
      }
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.5,
      ),
      itemCount: cards.length,
      itemBuilder: (context, idx) {
        final card = cards[idx];
        final val = card.title.contains('%') ? '${card.count}%' : card.count.toString();
        return AppStatCard(
          title: card.title,
          value: val,
          icon: getIcon(card.icon),
        );
      },
    );
  }

  Widget _buildTodaySummarySection(
    BuildContext context,
    AdminAttendanceSummaryModel summary,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: "Today's Checkpoints"),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetricItem(context, summary.studentsPresent.toString(), 'Present'),
                    _buildMetricItem(context, summary.studentsAbsent.toString(), 'Absent'),
                    _buildMetricItem(context, '${summary.attendancePercentage}%', 'Avg Attendance'),
                  ],
                ),
                const Divider(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetricItem(context, summary.activeSessions.toString(), 'Active Sessions'),
                    _buildMetricItem(context, summary.completedSessions.toString(), 'Completed Sessions'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricItem(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
      ],
    );
  }

  Widget _buildQuickActionsSection(
    BuildContext context,
    List<AdminQuickActionModel> actions,
    bool isDark,
  ) {
    IconData getIcon(String name) {
      switch (name) {
        case 'people':
          return Icons.people;
        case 'badge':
          return Icons.badge;
        case 'domain':
          return Icons.domain;
        case 'book':
          return Icons.book;
        case 'description':
          return Icons.description;
        case 'settings':
          return Icons.settings;
        case 'calendar_today':
          return Icons.calendar_today;
        case 'calendar_view_day':
          return Icons.calendar_view_day;
        case 'assignment':
          return Icons.assignment;
        default:
          return Icons.grid_view;
      }
    }

    final enabledActions = actions.where((act) => act.enabled).toList();
    final List<AdminQuickActionModel> localActions = [...enabledActions];

    if (!localActions.any((act) => act.route == '/subjects' || act.title == 'Manage Subjects')) {
      localActions.add(const AdminQuickActionModel(
        id: 100,
        title: 'Manage Subjects',
        icon: 'book',
        route: '/subjects',
        enabled: true,
      ));
    }
    if (!localActions.any((act) => act.route == '/academic-years' || act.title == 'Manage Academic Years')) {
      localActions.add(const AdminQuickActionModel(
        id: 101,
        title: 'Manage Academic Years',
        icon: 'calendar_today',
        route: '/academic-years',
        enabled: true,
      ));
    }
    if (!localActions.any((act) => act.route == '/semesters' || act.title == 'Manage Semesters')) {
      localActions.add(const AdminQuickActionModel(
        id: 102,
        title: 'Manage Semesters',
        icon: 'calendar_view_day',
        route: '/semesters',
        enabled: true,
      ));
    }
    if (!localActions.any((act) => act.route == '/subject-allocations' || act.title == 'Subject Allocations')) {
      localActions.add(const AdminQuickActionModel(
        id: 103,
        title: 'Subject Allocations',
        icon: 'assignment',
        route: '/subject-allocations',
        enabled: true,
      ));
    }


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Quick Actions'),
        const SizedBox(height: AppSpacing.sm),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            childAspectRatio: 1.0,
          ),
          itemCount: localActions.length,
          itemBuilder: (context, idx) {
            final act = localActions[idx];
            return AppCard(
              padding: EdgeInsets.zero,
              child: InkWell(
                onTap: () {
                  if (act.route == '/students' || act.title == 'Manage Students') {
                    context.push(RoutePaths.adminStudents);
                  } else if (act.route == '/faculty' || act.title == 'Manage Faculty') {
                    context.push(RoutePaths.adminFaculty);
                  } else if (act.route == '/departments' || act.title == 'Manage Departments') {
                    context.push(RoutePaths.adminDepartments);
                  } else if (act.route == '/courses' || act.title == 'Manage Courses') {
                    context.push(RoutePaths.adminCourses);
                  } else if (act.route == '/subjects' || act.title == 'Manage Subjects') {
                    context.push(RoutePaths.adminSubjects);
                  } else if (act.route == '/academic-years' || act.title == 'Manage Academic Years') {
                    context.push(RoutePaths.adminAcademicYears);
                  } else if (act.route == '/semesters' || act.title == 'Manage Semesters') {
                    context.push(RoutePaths.adminSemesters);
                  } else if (act.route == '/subject-allocations' || act.title == 'Subject Allocations') {
                    context.push(RoutePaths.adminSubjectAllocations);
                  } else if (act.route == '/reports' || act.title == 'Generate Reports') {
                    context.push(RoutePaths.adminReports);
                  } else if (act.route == '/settings' || act.title == 'System Settings') {
                    context.push(RoutePaths.adminSettings);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Navigating to ${act.title}...')),
                    );
                  }

                },

                borderRadius: AppRadius.card,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        getIcon(act.icon),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Expanded(
                        child: Center(
                          child: Text(
                            act.title,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildActiveSessionsSection(
    BuildContext context,
    List<AdminActiveQRSessionModel> sessions,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Active QR Sessions'),
        const SizedBox(height: AppSpacing.sm),
        if (sessions.isEmpty)
          const AppCard(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.qr_code_2_rounded, size: 40, color: Colors.grey),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      'No active QR sessions',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          ...sessions.map((session) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.sensors,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                session.subject,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${session.faculty} • ${session.department}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const AppBadge(
                          type: AppStatusType.active,
                          customLabel: 'LIVE',
                        ),
                      ],
                    ),
                  ),
                ),
              )),
      ],
    );
  }

  Widget _buildAnalyticsSection(
    BuildContext context,
    AdminAnalyticsModel analytics,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Attendance Analytics'),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Department Performance Trend',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: AppSpacing.md),
                ...analytics.departmentAverages.map((avg) {
                  final hasData = avg.value >= 0;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(avg.xLabel, style: const TextStyle(fontSize: 12)),
                            Text(
                              hasData ? '${avg.value}%' : 'No attendance data',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: hasData ? (avg.value / 100.0) : 0.0,
                            minHeight: 8,
                            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                            color: !hasData
                                ? Theme.of(context).colorScheme.outline
                                : (avg.value < 75.0 ? Colors.red : Theme.of(context).colorScheme.primary),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDepartmentStatsSection(
    BuildContext context,
    List<AdminDepartmentStatisticsModel> depts,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Department Statistics'),
        const SizedBox(height: AppSpacing.sm),
        ...depts.map((d) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              d.departmentName,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          AppBadge(
                            type: d.attendancePercentage < 0
                                ? AppStatusType.pending
                                : (d.attendancePercentage < 75.0 ? AppStatusType.absent : AppStatusType.present),
                            customLabel: d.attendancePercentage < 0 ? 'No data' : '${d.attendancePercentage}%',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildMiniStat(d.studentCount.toString(), 'Students'),
                          _buildMiniStat(d.facultyCount.toString(), 'Faculty'),
                          _buildMiniStat(d.activeSessions.toString(), 'Active Sess.'),
                          _buildMiniStat(d.lowAttendanceStudentsCount.toString(), 'Low Attnd.'),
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

  Widget _buildMiniStat(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildFacultyOverviewSection(
    BuildContext context,
    List<AdminFacultyOverviewModel> faculties,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Faculty Overview'),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: faculties.length,
            separatorBuilder: (context, idx) => const Divider(height: 1),
            itemBuilder: (context, idx) {
              final fac = faculties[idx];
              return ListTile(
                title: Text(fac.facultyName, style: const TextStyle(fontWeight: FontWeight.w500)),
                subtitle: Text('${fac.department} • Conducted: ${fac.attendanceSessionsConducted}'),
                trailing: Text(
                  fac.status,
                  style: TextStyle(
                    color: fac.status == 'Active' ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStudentOverviewSection(
    BuildContext context,
    AdminStudentOverviewModel overview,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'Student Overview'),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetricItem(context, overview.lowAttendanceStudentsCount.toString(), 'Below 75%'),
                    _buildMetricItem(context, overview.topAttendanceStudentsCount.toString(), 'Above 90%'),
                    _buildMetricItem(context, overview.absentTodayCount.toString(), 'Absent Today'),
                  ],
                ),
                const Divider(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMetricItem(context, overview.newRegistrationsCount.toString(), '7d Registrations'),
                    _buildMetricItem(context, overview.inactiveStudentsCount.toString(), 'Inactive'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivitiesSection(
    BuildContext context,
    List<AdminRecentActivityModel> activities,
    bool isDark,
  ) {
    Color getPriorityColor(String p) {
      if (p == 'HIGH') return Colors.red;
      if (p == 'MEDIUM') return Colors.orange;
      return Colors.blue;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'System Activities'),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (context, idx) => const Divider(height: 1),
            itemBuilder: (context, idx) {
              final act = activities[idx];
              return ListTile(
                leading: Icon(Icons.circle, size: 10, color: getPriorityColor(act.priority)),
                title: Text(act.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                subtitle: Text(act.description),
                trailing: Text(
                  act.category,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSystemInfoSection(
    BuildContext context,
    AdminSystemInfoModel info,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(title: 'System Administration'),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                _buildSystemInfoRow('Academic Year', info.currentAcademicYear),
                const Divider(),
                _buildSystemInfoRow('Semester', info.currentSemester),
                const Divider(),
                _buildSystemInfoRow('App Version', info.appVersion),
                const Divider(),
                _buildSystemInfoRow(
                  'Database Connectivity',
                  info.databaseConnectivity ? 'CONNECTED' : 'DISCONNECTED',
                  valueColor: info.databaseConnectivity ? Colors.green : Colors.red,
                ),
                const Divider(),
                _buildSystemInfoRow('Server Logs Exported', info.totalExportsCount.toString()),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSystemInfoRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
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
              'Unable to load dashboard',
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
              onPressed: () => ref.read(adminDashboardProvider.notifier).fetchDashboard(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
