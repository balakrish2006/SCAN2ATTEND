import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/providers/auth_notifier.dart';
import '../../features/student/presentation/screens/student_dashboard_screen.dart';
import '../../features/student/presentation/screens/qr_scanner_screen.dart';
import '../../features/student/presentation/screens/attendance_history_screen.dart';
import '../../features/student/presentation/screens/student_profile_screen.dart';
import '../../features/faculty/presentation/screens/faculty_dashboard_screen.dart';
import '../../features/faculty/presentation/screens/faculty_create_session_screen.dart';
import '../../features/faculty/presentation/screens/faculty_active_session_screen.dart';
import '../../features/faculty/presentation/screens/faculty_profile_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/admin/presentation/screens/admin_student_management_screen.dart';
import '../../features/admin/presentation/screens/admin_student_details_screen.dart';
import '../../features/admin/presentation/screens/admin_faculty_management_screen.dart';
import '../../features/admin/presentation/screens/admin_faculty_details_screen.dart';
import '../../features/admin/presentation/screens/admin_department_management_screen.dart';
import '../../features/admin/presentation/screens/admin_department_details_screen.dart';
import '../../features/admin/presentation/screens/admin_course_management_screen.dart';
import '../../features/admin/presentation/screens/admin_course_details_screen.dart';
import '../../features/admin/presentation/screens/admin_subject_management_screen.dart';
import '../../features/admin/presentation/screens/admin_subject_details_screen.dart';
import '../../features/admin/presentation/screens/admin_academic_year_management_screen.dart';
import '../../features/admin/presentation/screens/admin_academic_year_details_screen.dart';
import '../../features/admin/presentation/screens/admin_semester_management_screen.dart';
import '../../features/admin/presentation/screens/admin_semester_details_screen.dart';
import '../../features/admin/presentation/screens/admin_reports_screen.dart';
import '../../features/admin/presentation/screens/admin_reports_details_screen.dart';
import '../../features/notifications/presentation/screens/notification_screen.dart';
import '../../features/admin/presentation/screens/admin_settings_screen.dart';
import '../../features/admin/presentation/screens/subject_allocation_screen.dart';
import 'route_names.dart';



part 'router.g.dart';

class RouterRefreshListenable extends ChangeNotifier {
  RouterRefreshListenable(Ref ref) {
    ref.listen(authNotifierProvider, (_, __) => notifyListeners());
  }
}

@riverpod
GoRouter router(RouterRef ref) {
  final refreshListenable = RouterRefreshListenable(ref);
  ref.onDispose(() => refreshListenable.dispose());

  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: refreshListenable,
    redirect: (context, state) {
      final authState = ref.read(authNotifierProvider);
      final location = state.matchedLocation;
      debugPrint('=== router redirect: location=$location, authState=${authState.runtimeType} ===');

      final isLoggingIn = location == RoutePaths.login;
      final isSplash = location == RoutePaths.splash;

      final redir = authState.maybeWhen(
        initial: () {
          return isSplash ? null : RoutePaths.splash;
        },
        checkingSession: () {
          return isSplash ? null : RoutePaths.splash;
        },
        sessionRestoreFailed: (_) {
          return isSplash ? null : RoutePaths.splash;
        },
        authenticated: (_, role, __) {
          final String targetDashboard;
          if (role == 'STUDENT') {
            targetDashboard = RoutePaths.studentDashboard;
          } else if (role == 'FACULTY') {
            targetDashboard = RoutePaths.facultyDashboard;
          } else if (role == 'ADMIN') {
            targetDashboard = RoutePaths.adminDashboard;
          } else {
            return RoutePaths.login;
          }

          if (isLoggingIn || isSplash) {
            return targetDashboard;
          }

          // Guard mismatching routes
          if (location.startsWith('/student') && role != 'STUDENT') {
            return targetDashboard;
          }
          if (location.startsWith('/faculty') && role != 'FACULTY') {
            return targetDashboard;
          }
          if (location.startsWith('/admin') && role != 'ADMIN') {
            return targetDashboard;
          }

          return null;
        },
        orElse: () {
          if (!isLoggingIn) {
            return RoutePaths.login;
          }
          return null;
        },
      );
      return redir;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentDashboard,
        name: RouteNames.studentDashboard,
        builder: (context, state) => const StudentDashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentScan,
        name: RouteNames.studentScan,
        builder: (context, state) => const QrScannerScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentHistory,
        name: RouteNames.studentHistory,
        builder: (context, state) => const AttendanceHistoryScreen(),
      ),
      GoRoute(
        path: RoutePaths.studentProfile,
        name: RouteNames.studentProfile,
        builder: (context, state) => const StudentProfileScreen(),
      ),
      GoRoute(
        path: RoutePaths.facultyDashboard,
        name: RouteNames.facultyDashboard,
        builder: (context, state) => const FacultyDashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.facultyCreateSession,
        name: RouteNames.facultyCreateSession,
        builder: (context, state) => const FacultyCreateSessionScreen(),
      ),
      GoRoute(
        path: RoutePaths.facultyActiveSession,
        name: RouteNames.facultyActiveSession,
        builder: (context, state) => const FacultyActiveSessionScreen(),
      ),
      GoRoute(
        path: RoutePaths.facultyProfile,
        name: RouteNames.facultyProfile,
        builder: (context, state) => const FacultyProfileScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminDashboard,
        name: RouteNames.adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminStudents,
        name: RouteNames.adminStudents,
        builder: (context, state) => const AdminStudentManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminStudentDetails,
        name: RouteNames.adminStudentDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminStudentDetailsScreen(studentId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminFaculty,
        name: RouteNames.adminFaculty,
        builder: (context, state) => const AdminFacultyManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminFacultyDetails,
        name: RouteNames.adminFacultyDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminFacultyDetailsScreen(facultyId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminDepartments,
        name: RouteNames.adminDepartments,
        builder: (context, state) => const AdminDepartmentManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminDepartmentDetails,
        name: RouteNames.adminDepartmentDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminDepartmentDetailsScreen(departmentId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminCourses,
        name: RouteNames.adminCourses,
        builder: (context, state) => const AdminCourseManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminCourseDetails,
        name: RouteNames.adminCourseDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminCourseDetailsScreen(courseId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminSubjects,
        name: RouteNames.adminSubjects,
        builder: (context, state) => const AdminSubjectManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminSubjectDetails,
        name: RouteNames.adminSubjectDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminSubjectDetailsScreen(subjectId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminAcademicYears,
        name: RouteNames.adminAcademicYears,
        builder: (context, state) => const AdminAcademicYearManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminAcademicYearDetails,
        name: RouteNames.adminAcademicYearDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminAcademicYearDetailsScreen(academicYearId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminSemesters,
        name: RouteNames.adminSemesters,
        builder: (context, state) => const AdminSemesterManagementScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminSemesterDetails,
        name: RouteNames.adminSemesterDetails,
        builder: (context, state) {
          final idStr = state.pathParameters['id'] ?? '0';
          final id = int.tryParse(idStr) ?? 0;
          return AdminSemesterDetailsScreen(semesterId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.adminReports,
        name: RouteNames.adminReports,
        builder: (context, state) => const AdminReportsScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminReportDetails,
        name: RouteNames.adminReportDetails,
        builder: (context, state) => const AdminReportsDetailsScreen(),
      ),
      GoRoute(
        path: RoutePaths.notifications,
        name: RouteNames.notifications,
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminSettings,
        name: RouteNames.adminSettings,
        builder: (context, state) => const AdminSettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.adminSubjectAllocations,
        name: RouteNames.adminSubjectAllocations,
        builder: (context, state) => const SubjectAllocationScreen(),
      ),
    ],
  );
}

