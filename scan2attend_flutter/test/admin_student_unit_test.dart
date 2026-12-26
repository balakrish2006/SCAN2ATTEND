import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_student_model.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_course_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_student_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_student_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_student_provider.dart';

class FakeAdminStudentRepository implements AdminStudentRepository {
  bool shouldFail = false;

  final mockStudent = const AdminStudentModel(
    studentId: 1,
    userId: 10,
    registerNumber: 'REG001',
    courseId: 1,
    courseCode: 'CSE',
    email: 'alice@college.edu',
    firstName: 'Alice',
    lastName: 'Smith',
  );

  final mockCourse = const AdminCourseModel(
    courseId: 1,
    courseName: 'Computer Science',
    courseCode: 'CSE',
    durationSemesters: 8,
    departmentId: 2,
    departmentName: 'Engineering',
  );

  @override
  Future<List<AdminStudentModel>> getAllStudents() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockStudent];
  }

  @override
  Future<AdminStudentModel> getStudentById(int studentId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockStudent;
  }

  @override
  Future<AdminStudentModel> getStudentByRegisterNumber(String registerNumber) async {
    if (shouldFail) throw Exception('API Failure');
    return mockStudent;
  }

  @override
  Future<void> registerStudent(Map<String, dynamic> registerData) async {
    if (shouldFail) throw Exception('API Failure');
  }

  @override
  Future<AdminStudentModel> updateStudent(int studentId, Map<String, dynamic> updateData) async {
    if (shouldFail) throw Exception('API Failure');
    return mockStudent.copyWith(
      registerNumber: updateData['registerNumber'] as String,
      courseId: updateData['courseId'] as int,
    );
  }

  @override
  Future<void> deleteStudent(int studentId) async {
    if (shouldFail) throw Exception('API Failure');
  }

  @override
  Future<List<AdminCourseModel>> getAllCourses() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockCourse];
  }
}

void main() {
  group('Admin Student Model Serialization Tests', () {
    test('AdminStudentModel JSON Serialization', () {
      const student = AdminStudentModel(
        studentId: 1,
        userId: 10,
        registerNumber: 'REG001',
        courseId: 1,
        courseCode: 'CSE',
        email: 'alice@college.edu',
        firstName: 'Alice',
        lastName: 'Smith',
      );
      final json = student.toJson();
      expect(json['studentId'], 1);
      expect(json['firstName'], 'Alice');

      final parsed = AdminStudentModel.fromJson(json);
      expect(parsed.registerNumber, 'REG001');
    });

    test('AdminCourseModel JSON Serialization', () {
      const course = AdminCourseModel(
        courseId: 1,
        courseName: 'Computer Science',
        courseCode: 'CSE',
        durationSemesters: 8,
        departmentId: 2,
        departmentName: 'Engineering',
      );
      final json = course.toJson();
      expect(json['courseName'], 'Computer Science');

      final parsed = AdminCourseModel.fromJson(json);
      expect(parsed.courseCode, 'CSE');
    });
  });

  group('Admin Student Riverpod Provider Tests', () {
    late FakeAdminStudentRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminStudentRepository();
      container = ProviderContainer(
        overrides: [
          adminStudentRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial student list and courses', () async {
      final studentsVal = await container.read(adminStudentListProvider.future);
      expect(studentsVal.length, 1);
      expect(studentsVal[0].firstName, 'Alice');

      final coursesVal = await container.read(adminCoursesProvider.future);
      expect(coursesVal.length, 1);
      expect(coursesVal[0].courseCode, 'CSE');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminStudentListProvider.notifier).refresh();
      final state = container.read(adminStudentListProvider);
      expect(state.hasError, true);
    });

    test('Updates student successfully in local state', () async {
      await container.read(adminStudentListProvider.future);
      
      await container.read(adminStudentListProvider.notifier).updateStudent(
        1,
        {'registerNumber': 'NEW_REG_007', 'courseId': 1},
      );
      
      final state = container.read(adminStudentListProvider);
      expect(state.value![0].registerNumber, 'NEW_REG_007');
    });

    test('Deletes student successfully from local state', () async {
      await container.read(adminStudentListProvider.future);
      
      await container.read(adminStudentListProvider.notifier).deleteStudent(1);
      
      final state = container.read(adminStudentListProvider);
      expect(state.value!.length, 0);
    });
  });
}
