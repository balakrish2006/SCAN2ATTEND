import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_academic_year_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_academic_year_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_academic_year_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_academic_year_provider.dart';

class FakeAdminAcademicYearRepository implements AdminAcademicYearRepository {
  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicateLabel = false;

  final mockYear = const AdminAcademicYearModel(
    academicYearId: 1,
    startYear: 2026,
    endYear: 2027,
    label: '2026-2027',
    isCurrent: true,
  );

  @override
  Future<List<AdminAcademicYearModel>> getAllAcademicYears() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockYear];
  }

  @override
  Future<AdminAcademicYearModel> getAcademicYearById(int academicYearId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockYear;
  }

  @override
  Future<AdminAcademicYearModel> createAcademicYear(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicateLabel) throw Exception('Label already exists');
    return AdminAcademicYearModel(
      academicYearId: 2,
      startYear: data['startYear'] as int,
      endYear: data['endYear'] as int,
      label: data['label'] as String,
      isCurrent: data['isCurrent'] as bool,
    );
  }

  @override
  Future<AdminAcademicYearModel> updateAcademicYear(int academicYearId, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    return mockYear.copyWith(
      startYear: data['startYear'] as int,
      endYear: data['endYear'] as int,
      label: data['label'] as String,
      isCurrent: data['isCurrent'] as bool,
    );
  }

  @override
  Future<void> deleteAcademicYear(int academicYearId) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('Academic year cannot be deleted because it is being used by existing academic records.');
    }
  }
}

void main() {
  group('Admin Academic Year Model Serialization Tests', () {
    test('AdminAcademicYearModel JSON Serialization', () {
      const year = AdminAcademicYearModel(
        academicYearId: 1,
        startYear: 2026,
        endYear: 2027,
        label: '2026-2027',
        isCurrent: true,
      );
      final json = year.toJson();
      expect(json['academicYearId'], 1);
      expect(json['startYear'], 2026);
      expect(json['endYear'], 2027);
      expect(json['label'], '2026-2027');
      expect(json['isCurrent'], true);

      final parsed = AdminAcademicYearModel.fromJson(json);
      expect(parsed.label, '2026-2027');
      expect(parsed.isCurrent, true);
    });
  });

  group('Admin Academic Year Riverpod Provider Tests', () {
    late FakeAdminAcademicYearRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminAcademicYearRepository();
      container = ProviderContainer(
        overrides: [
          adminAcademicYearRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial academic year list', () async {
      final list = await container.read(adminAcademicYearListProvider.future);
      expect(list.length, 1);
      expect(list[0].label, '2026-2027');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminAcademicYearListProvider.notifier).refresh();
      final state = container.read(adminAcademicYearListProvider);
      expect(state.hasError, true);
    });


    test('Creates academic year successfully (not current)', () async {
      await container.read(adminAcademicYearListProvider.future);
      
      await container.read(adminAcademicYearListProvider.notifier).createAcademicYear({
        'startYear': 2027,
        'endYear': 2028,
        'label': '2027-2028',
        'isCurrent': false,
      });
      
      final state = container.read(adminAcademicYearListProvider);
      expect(state.value!.length, 2);
      expect(state.value![0].isCurrent, true);
      expect(state.value![1].isCurrent, false);
    });

    test('Creates current academic year (triggers exclusivity reset)', () async {
      await container.read(adminAcademicYearListProvider.future);
      
      await container.read(adminAcademicYearListProvider.notifier).createAcademicYear({
        'startYear': 2027,
        'endYear': 2028,
        'label': '2027-2028',
        'isCurrent': true,
      });
      
      final state = container.read(adminAcademicYearListProvider);
      expect(state.value!.length, 2);
      // Previous mockYear should have isCurrent reset to false locally
      expect(state.value![0].isCurrent, false);
      expect(state.value![1].isCurrent, true);
    });

    test('Handles duplicate label creation error', () async {
      await container.read(adminAcademicYearListProvider.future);
      fakeRepo.shouldFailDuplicateLabel = true;
      
      expect(
        () => container.read(adminAcademicYearListProvider.notifier).createAcademicYear({
          'startYear': 2026,
          'endYear': 2027,
          'label': '2026-2027',
          'isCurrent': false,
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Updates academic year successfully in local state', () async {
      await container.read(adminAcademicYearListProvider.future);
      
      await container.read(adminAcademicYearListProvider.notifier).updateAcademicYear(
        1,
        {
          'startYear': 2026,
          'endYear': 2027,
          'label': '2026-2027 Updated',
          'isCurrent': true,
        },
      );
      
      final state = container.read(adminAcademicYearListProvider);
      expect(state.value![0].label, '2026-2027 Updated');
    });

    test('Deletes academic year successfully', () async {
      await container.read(adminAcademicYearListProvider.future);
      
      await container.read(adminAcademicYearListProvider.notifier).deleteAcademicYear(1);
      
      final state = container.read(adminAcademicYearListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete constraint error (dependency rejection)', () async {
      await container.read(adminAcademicYearListProvider.future);
      fakeRepo.shouldFailDeleteDependency = true;
      
      expect(
        () => container.read(adminAcademicYearListProvider.notifier).deleteAcademicYear(1),
        throwsA(isA<Exception>()),
      );
      
      final state = container.read(adminAcademicYearListProvider);
      expect(state.value!.length, 1);
    });
  });
}
