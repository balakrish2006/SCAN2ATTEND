import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_department_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_department_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_department_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_department_provider.dart';

class FakeAdminDepartmentRepository implements AdminDepartmentRepository {
  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicateCode = false;

  final mockDepartment = const AdminDepartmentModel(
    departmentId: 1,
    departmentName: 'Computer Science & Engineering',
    departmentCode: 'CSE',
  );

  @override
  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockDepartment];
  }

  @override
  Future<AdminDepartmentModel> getDepartmentById(int departmentId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockDepartment;
  }

  @override
  Future<AdminDepartmentModel> createDepartment(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicateCode) throw Exception('Department code already exists');
    return AdminDepartmentModel(
      departmentId: 2,
      departmentName: data['departmentName'] as String,
      departmentCode: data['departmentCode'] as String,
    );
  }

  @override
  Future<AdminDepartmentModel> updateDepartment(int departmentId, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    return mockDepartment.copyWith(
      departmentName: data['departmentName'] as String,
      departmentCode: data['departmentCode'] as String,
    );
  }

  @override
  Future<void> deleteDepartment(int departmentId) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('Unable to delete department because it is referenced by existing faculty or courses.');
    }
  }
}

void main() {
  group('Admin Department Model Serialization Tests', () {
    test('AdminDepartmentModel JSON Serialization', () {
      const dept = AdminDepartmentModel(
        departmentId: 1,
        departmentName: 'Electrical Engineering',
        departmentCode: 'EE',
      );
      final json = dept.toJson();
      expect(json['departmentId'], 1);
      expect(json['departmentName'], 'Electrical Engineering');

      final parsed = AdminDepartmentModel.fromJson(json);
      expect(parsed.departmentCode, 'EE');
    });
  });

  group('Admin Department Riverpod Provider Tests', () {
    late FakeAdminDepartmentRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminDepartmentRepository();
      container = ProviderContainer(
        overrides: [
          adminDepartmentRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial department list', () async {
      final list = await container.read(adminDepartmentListProvider.future);
      expect(list.length, 1);
      expect(list[0].departmentCode, 'CSE');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminDepartmentListProvider.notifier).refresh();
      final state = container.read(adminDepartmentListProvider);
      expect(state.hasError, true);
    });

    test('Creates department successfully in local state', () async {
      await container.read(adminDepartmentListProvider.future);
      
      await container.read(adminDepartmentListProvider.notifier).createDepartment({
        'departmentName': 'Mechanical Engineering',
        'departmentCode': 'ME',
      });
      
      final state = container.read(adminDepartmentListProvider);
      expect(state.value!.length, 2);
      expect(state.value![1].departmentCode, 'ME');
    });

    test('Handles create department duplicate error', () async {
      await container.read(adminDepartmentListProvider.future);
      fakeRepo.shouldFailDuplicateCode = true;
      
      expect(
        () => container.read(adminDepartmentListProvider.notifier).createDepartment({
          'departmentName': 'Computer Science & Engineering',
          'departmentCode': 'CSE',
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Updates department successfully in local state', () async {
      await container.read(adminDepartmentListProvider.future);
      
      await container.read(adminDepartmentListProvider.notifier).updateDepartment(
        1,
        {'departmentName': 'CSE New', 'departmentCode': 'CSEN'},
      );
      
      final state = container.read(adminDepartmentListProvider);
      expect(state.value![0].departmentName, 'CSE New');
      expect(state.value![0].departmentCode, 'CSEN');
    });

    test('Deletes department successfully (Case A - Success)', () async {
      await container.read(adminDepartmentListProvider.future);
      
      await container.read(adminDepartmentListProvider.notifier).deleteDepartment(1);
      
      final state = container.read(adminDepartmentListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete department failure (Case B - Dependency rejection)', () async {
      await container.read(adminDepartmentListProvider.future);
      fakeRepo.shouldFailDeleteDependency = true;
      
      expect(
        () => container.read(adminDepartmentListProvider.notifier).deleteDepartment(1),
        throwsA(isA<Exception>()),
      );
      
      // Verify department remains in the local list on mutation rejection
      final state = container.read(adminDepartmentListProvider);
      expect(state.value!.length, 1);
      expect(state.value![0].departmentCode, 'CSE');
    });
  });
}
