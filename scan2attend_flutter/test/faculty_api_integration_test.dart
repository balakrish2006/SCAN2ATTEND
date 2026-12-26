import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/faculty_dashboard_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/subject_allocation_model.dart';

void main() {
  group('Faculty API Integration Tests', () {
    late Dio dio;
    late String token;

    setUpAll(() async {
      dio = Dio(BaseOptions(
        baseUrl: 'http://localhost:8080',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ));

      // Login to get a valid faculty JWT
      try {
        final response = await dio.post(
          '/api/auth/login',
          data: {
            'email': 'ragu_fac@college.edu',
            'password': 'password',
          },
        );
        final responseData = response.data as Map<String, dynamic>;
        final dataMap = responseData['data'] as Map<String, dynamic>;
        token = dataMap['token'] as String;
        dio.options.headers['Authorization'] = 'Bearer $token';
      } catch (e) {
        fail('Failed to log in for integration testing: $e');
      }
    });

    test('Verify GET /api/faculty/dashboard parse success', () async {
      final response = await dio.get('/api/faculty/dashboard');
      expect(response.statusCode, 200);

      final responseData = response.data as Map<String, dynamic>;
      expect(responseData['success'], true);

      final dataMap = responseData['data'] as Map<String, dynamic>;
      final dashboard = FacultyDashboardModel.fromJson(dataMap);

      expect(dashboard.profile.facultyName, isNotEmpty);
      expect(dashboard.profile.designation, isNotEmpty);
      expect(dashboard.statistics.totalSubjects, isNotNull);
      expect(dashboard.today.totalClasses, isNotNull);
      expect(dashboard.upcomingClasses, isA<List>());
      expect(dashboard.subjects, isA<List>());
      expect(dashboard.recentAttendanceSessions, isA<List>());
      expect(dashboard.notifications, isA<List>());
      expect(dashboard.quickActions, isA<List>());
    });

    test('Verify GET /api/subject-allocations/my/active parse success', () async {
      final response = await dio.get('/api/subject-allocations/my/active');
      expect(response.statusCode, 200);

      final responseData = response.data as Map<String, dynamic>;
      expect(responseData['success'], true);

      final dataList = responseData['data'] as List<dynamic>;
      final allocations = dataList.map((item) => SubjectAllocationModel.fromJson(item as Map<String, dynamic>)).toList();

      expect(allocations, isA<List<SubjectAllocationModel>>());
    });
  });
}
