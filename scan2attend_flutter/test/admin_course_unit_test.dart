import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_course_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_course_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_course_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_course_provider.dart';

class FakeAdminCourseRepository implements AdminCourseRepository {
  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicateCode = false;

  final mockCourse = const AdminCourseModel(
    courseId: 1,
    courseName: 'Bachelor of Technology in Computer Science',
    courseCode: 'BTECH-CSE',
    durationSemesters: 8,
    departmentId: 1,
    departmentName: 'CSE',
  );

  @override
  Future<List<AdminCourseModel>> getAllCourses() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockCourse];
  }

  @override
  Future<AdminCourseModel> getCourseById(int courseId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockCourse;
  }

  @override
  Future<AdminCourseModel> createCourse(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicateCode) throw Exception('Course code already exists');
    return AdminCourseModel(
      courseId: 2,
      courseName: data['courseName'] as String,
      courseCode: data['courseCode'] as String,
      durationSemesters: data['durationSemesters'] as int,
      departmentId: data['departmentId'] as int,
      departmentName: 'CSE',
    );
  }

  @override
  Future<AdminCourseModel> updateCourse(int courseId, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    return mockCourse.copyWith(
      courseName: data['courseName'] as String,
      courseCode: data['courseCode'] as String,
      durationSemesters: data['durationSemesters'] as int,
      departmentId: data['departmentId'] as int,
    );
  }

  @override
  Future<void> deleteCourse(int courseId) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('Unable to delete course because it is referenced by existing students.');
    }
  }
}

void main() {
  group('Admin Course Model Serialization Tests', () {
    test('AdminCourseModel JSON Serialization', () {
      const course = AdminCourseModel(
        courseId: 1,
        courseName: 'Bachelor of Technology in Electronics',
        courseCode: 'BTECH-ECE',
        durationSemesters: 8,
        departmentId: 2,
        departmentName: 'ECE',
      );
      final json = course.toJson();
      expect(json['courseId'], 1);
      expect(json['courseName'], 'Bachelor of Technology in Electronics');

      final parsed = AdminCourseModel.fromJson(json);
      expect(parsed.courseCode, 'BTECH-ECE');
    });
  });

  group('Admin Course Riverpod Provider Tests', () {
    late FakeAdminCourseRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminCourseRepository();
      container = ProviderContainer(
        overrides: [
          adminCourseRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial course list', () async {
      final list = await container.read(adminCourseListProvider.future);
      expect(list.length, 1);
      expect(list[0].courseCode, 'BTECH-CSE');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminCourseListProvider.notifier).refresh();
      final state = container.read(adminCourseListProvider);
      expect(state.hasError, true);
    });

    test('Creates course successfully in local state', () async {
      await container.read(adminCourseListProvider.future);
      
      await container.read(adminCourseListProvider.notifier).createCourse({
        'courseName': 'Master of Technology in Information Technology',
        'courseCode': 'MTECH-IT',
        'durationSemesters': 4,
        'departmentId': 3,
      });
      
      final state = container.read(adminCourseListProvider);
      expect(state.value!.length, 2);
      expect(state.value![1].courseCode, 'MTECH-IT');
    });

    test('Handles create course duplicate error', () async {
      await container.read(adminCourseListProvider.future);
      fakeRepo.shouldFailDuplicateCode = true;
      
      expect(
        () => container.read(adminCourseListProvider.notifier).createCourse({
          'courseName': 'Bachelor of Technology in Computer Science',
          'courseCode': 'BTECH-CSE',
          'durationSemesters': 8,
          'departmentId': 1,
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Updates course successfully in local state', () async {
      await container.read(adminCourseListProvider.future);
      
      await container.read(adminCourseListProvider.notifier).updateCourse(
        1,
        {
          'courseName': 'BTECH CSE New',
          'courseCode': 'BTECH-CSEN',
          'durationSemesters': 8,
          'departmentId': 1,
        },
      );
      
      final state = container.read(adminCourseListProvider);
      expect(state.value![0].courseName, 'BTECH CSE New');
      expect(state.value![0].courseCode, 'BTECH-CSEN');
    });

    test('Deletes course successfully (Case A - Success)', () async {
      await container.read(adminCourseListProvider.future);
      
      await container.read(adminCourseListProvider.notifier).deleteCourse(1);
      
      final state = container.read(adminCourseListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete course failure (Case B - Dependency rejection)', () async {
      await container.read(adminCourseListProvider.future);
      fakeRepo.shouldFailDeleteDependency = true;
      
      expect(
        () => container.read(adminCourseListProvider.notifier).deleteCourse(1),
        throwsA(isA<Exception>()),
      );
      
      final state = container.read(adminCourseListProvider);
      expect(state.value!.length, 1);
      expect(state.value![0].courseCode, 'BTECH-CSE');
    });
  });
}
