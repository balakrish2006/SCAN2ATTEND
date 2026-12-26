import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_semester_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_semester_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_semester_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_semester_provider.dart';

class FakeAdminSemesterRepository implements AdminSemesterRepository {
  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicateNumber = false;

  final mockSemester = const AdminSemesterModel(
    semesterId: 1,
    semesterNumber: 1,
    semesterLabel: 'Semester 1',
  );

  @override
  Future<List<AdminSemesterModel>> getAllSemesters() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockSemester];
  }

  @override
  Future<AdminSemesterModel> getSemesterById(int semesterId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSemester;
  }

  @override
  Future<AdminSemesterModel> createSemester(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicateNumber) throw Exception('Semester number already exists');
    return AdminSemesterModel(
      semesterId: 2,
      semesterNumber: data['semesterNumber'] as int,
      semesterLabel: data['semesterLabel'] as String,
    );
  }

  @override
  Future<AdminSemesterModel> updateSemester(int semesterId, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSemester.copyWith(
      semesterNumber: data['semesterNumber'] as int,
      semesterLabel: data['semesterLabel'] as String,
    );
  }

  @override
  Future<void> deleteSemester(int semesterId) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('Semester cannot be deleted because it is being used by existing subjects or academic records.');
    }
  }
}

void main() {
  group('Admin Semester Model Serialization Tests', () {
    test('AdminSemesterModel JSON Serialization', () {
      const sem = AdminSemesterModel(
        semesterId: 1,
        semesterNumber: 1,
        semesterLabel: 'Semester 1',
      );
      final json = sem.toJson();
      expect(json['semesterId'], 1);
      expect(json['semesterNumber'], 1);
      expect(json['semesterLabel'], 'Semester 1');

      final parsed = AdminSemesterModel.fromJson(json);
      expect(parsed.semesterLabel, 'Semester 1');
      expect(parsed.semesterNumber, 1);
    });
  });

  group('Admin Semester Riverpod Provider Tests', () {
    late FakeAdminSemesterRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminSemesterRepository();
      container = ProviderContainer(
        overrides: [
          adminSemesterRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial semester list', () async {
      final list = await container.read(adminSemesterListProvider.future);
      expect(list.length, 1);
      expect(list[0].semesterLabel, 'Semester 1');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminSemesterListProvider.notifier).refresh();
      final state = container.read(adminSemesterListProvider);
      expect(state.hasError, true);
    });

    test('Creates semester successfully', () async {
      await container.read(adminSemesterListProvider.future);
      
      await container.read(adminSemesterListProvider.notifier).createSemester({
        'semesterNumber': 2,
        'semesterLabel': 'Semester 2',
      });
      
      final state = container.read(adminSemesterListProvider);
      expect(state.value!.length, 2);
      expect(state.value![1].semesterNumber, 2);
      expect(state.value![1].semesterLabel, 'Semester 2');
    });

    test('Handles duplicate semester number conflict', () async {
      await container.read(adminSemesterListProvider.future);
      fakeRepo.shouldFailDuplicateNumber = true;
      
      expect(
        () => container.read(adminSemesterListProvider.notifier).createSemester({
          'semesterNumber': 1,
          'semesterLabel': 'Semester 1 Duplicate',
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Updates semester successfully in local state', () async {
      await container.read(adminSemesterListProvider.future);
      
      await container.read(adminSemesterListProvider.notifier).updateSemester(
        1,
        {
          'semesterNumber': 1,
          'semesterLabel': 'Semester 1 Updated',
        },
      );
      
      final state = container.read(adminSemesterListProvider);
      expect(state.value![0].semesterLabel, 'Semester 1 Updated');
    });

    test('Deletes semester successfully', () async {
      await container.read(adminSemesterListProvider.future);
      
      await container.read(adminSemesterListProvider.notifier).deleteSemester(1);
      
      final state = container.read(adminSemesterListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete constraint error (dependency rejection)', () async {
      await container.read(adminSemesterListProvider.future);
      fakeRepo.shouldFailDeleteDependency = true;
      
      expect(
        () => container.read(adminSemesterListProvider.notifier).deleteSemester(1),
        throwsA(isA<Exception>()),
      );
      
      final state = container.read(adminSemesterListProvider);
      expect(state.value!.length, 1);
    });
  });
}
