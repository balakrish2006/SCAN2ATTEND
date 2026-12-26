import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_faculty_model.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_department_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_faculty_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_faculty_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_faculty_provider.dart';

class FakeAdminFacultyRepository implements AdminFacultyRepository {
  bool shouldFail = false;

  final mockFaculty = const AdminFacultyModel(
    facultyId: 1,
    userId: 10,
    employeeId: 'EMP001',
    departmentId: 1,
    departmentCode: 'CSE',
    designation: 'Associate Professor',
    email: 'grace@college.edu',
    firstName: 'Grace',
    lastName: 'Hopper',
  );

  final mockDepartment = const AdminDepartmentModel(
    departmentId: 1,
    departmentName: 'Computer Science',
    departmentCode: 'CSE',
  );

  @override
  Future<List<AdminFacultyModel>> getAllFaculty() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockFaculty];
  }

  @override
  Future<AdminFacultyModel> getFacultyById(int facultyId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockFaculty;
  }

  @override
  Future<void> registerFaculty(Map<String, dynamic> registerData) async {
    if (shouldFail) throw Exception('API Failure');
  }

  @override
  Future<AdminFacultyModel> updateFaculty(int facultyId, Map<String, dynamic> updateData) async {
    if (shouldFail) throw Exception('API Failure');
    return mockFaculty.copyWith(
      employeeId: updateData['employeeId'] as String,
      departmentId: updateData['departmentId'] as int,
      designation: updateData['designation'] as String?,
    );
  }

  @override
  Future<void> deleteFaculty(int facultyId) async {
    if (shouldFail) throw Exception('API Failure');
  }

  @override
  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockDepartment];
  }
}

void main() {
  group('Admin Faculty Model Serialization Tests', () {
    test('AdminFacultyModel JSON Serialization', () {
      const faculty = AdminFacultyModel(
        facultyId: 1,
        userId: 10,
        employeeId: 'EMP001',
        departmentId: 1,
        departmentCode: 'CSE',
        designation: 'Professor',
        email: 'grace@college.edu',
        firstName: 'Grace',
        lastName: 'Hopper',
      );
      final json = faculty.toJson();
      expect(json['facultyId'], 1);
      expect(json['employeeId'], 'EMP001');

      final parsed = AdminFacultyModel.fromJson(json);
      expect(parsed.firstName, 'Grace');
    });

    test('AdminDepartmentModel JSON Serialization', () {
      const dept = AdminDepartmentModel(
        departmentId: 1,
        departmentName: 'Computer Science',
        departmentCode: 'CSE',
      );
      final json = dept.toJson();
      expect(json['departmentName'], 'Computer Science');

      final parsed = AdminDepartmentModel.fromJson(json);
      expect(parsed.departmentCode, 'CSE');
    });
  });

  group('Admin Faculty Riverpod Provider Tests', () {
    late FakeAdminFacultyRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminFacultyRepository();
      container = ProviderContainer(
        overrides: [
          adminFacultyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial faculty list and departments', () async {
      final facultyVal = await container.read(adminFacultyListProvider.future);
      expect(facultyVal.length, 1);
      expect(facultyVal[0].firstName, 'Grace');

      final deptsVal = await container.read(adminDepartmentsProvider.future);
      expect(deptsVal.length, 1);
      expect(deptsVal[0].departmentCode, 'CSE');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminFacultyListProvider.notifier).refresh();
      final state = container.read(adminFacultyListProvider);
      expect(state.hasError, true);
    });

    test('Updates faculty successfully in local state', () async {
      await container.read(adminFacultyListProvider.future);
      
      await container.read(adminFacultyListProvider.notifier).updateFaculty(
        1,
        {'employeeId': 'EMP_NEW_77', 'departmentId': 1, 'designation': 'HOD'},
      );
      
      final state = container.read(adminFacultyListProvider);
      expect(state.value![0].employeeId, 'EMP_NEW_77');
      expect(state.value![0].designation, 'HOD');
    });

    test('Deletes faculty successfully from local state', () async {
      await container.read(adminFacultyListProvider.future);
      
      await container.read(adminFacultyListProvider.notifier).deleteFaculty(1);
      
      final state = container.read(adminFacultyListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete faculty failure and retains local state', () async {
      await container.read(adminFacultyListProvider.future);
      fakeRepo.shouldFail = true;
      
      expect(
        () => container.read(adminFacultyListProvider.notifier).deleteFaculty(1),
        throwsA(isA<Exception>()),
      );
      
      final state = container.read(adminFacultyListProvider);
      expect(state.value!.length, 1);
      expect(state.value![0].firstName, 'Grace');
    });
  });
}
