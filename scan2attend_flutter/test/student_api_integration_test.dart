import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:scan2attend_flutter/features/student/data/models/student_dashboard_model.dart';
import 'package:scan2attend_flutter/features/student/data/models/student_response.dart';
import 'package:scan2attend_flutter/features/student/data/models/attendance_history_page_model.dart';

void main() {
  group('Student API Integration Tests', () {
    late Dio dio;
    late String token;

    setUpAll(() async {
      dio = Dio(BaseOptions(
        baseUrl: 'http://localhost:8080',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ));

      // Login to get a valid student JWT
      try {
        final response = await dio.post(
          '/api/auth/login',
          data: {
            'email': 'student01_cse@college.edu',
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

    test('Verify GET /api/student/dashboard parse success', () async {
      final response = await dio.get('/api/student/dashboard');
      expect(response.statusCode, 200);

      final responseData = response.data as Map<String, dynamic>;
      expect(responseData['success'], true);

      final dataMap = responseData['data'] as Map<String, dynamic>;
      final dashboard = StudentDashboardModel.fromJson(dataMap);

      expect(dashboard.profile.studentName, isNotEmpty);
      expect(dashboard.profile.registerNumber, isNotEmpty);
      expect(dashboard.statistics.overallAttendancePercentage, isNotNull);
      expect(dashboard.todayClasses, isA<List>());
    });

    test('Verify GET /api/students/me parse success', () async {
      final response = await dio.get('/api/students/me');
      expect(response.statusCode, 200);

      final responseData = response.data as Map<String, dynamic>;
      expect(responseData['success'], true);

      final dataMap = responseData['data'] as Map<String, dynamic>;
      final profile = StudentResponseModel.fromJson(dataMap);

      expect(profile.studentId, isNotNull);
      expect(profile.email, 'student01_cse@college.edu');
    });

    test('Verify GET /api/attendance/my/history parse success', () async {
      final response = await dio.get(
        '/api/attendance/my/history',
        queryParameters: {'page': 0, 'size': 5},
      );
      expect(response.statusCode, 200);

      final responseData = response.data as Map<String, dynamic>;
      expect(responseData['success'], true);

      final dataMap = responseData['data'] as Map<String, dynamic>;
      final historyPage = AttendanceHistoryPageModel.fromJson(dataMap);

      expect(historyPage.content, isA<List>());
    });
  });
}
