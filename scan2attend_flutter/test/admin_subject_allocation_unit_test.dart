import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_section_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/subject_allocation_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_subject_allocation_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_subject_allocation_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_subject_allocation_provider.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_section_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_section_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_section_provider.dart';

class FakeAdminSectionRepository implements AdminSectionRepository {
  @override
  Future<List<AdminSectionModel>> getAllSections() async {
    return const [
      AdminSectionModel(
        sectionId: 10,
        sectionName: 'Section A',
        courseId: 2,
        courseCode: 'BSC-CS',
      )
    ];
  }
}

class FakeAdminSubjectAllocationRepository implements AdminSubjectAllocationRepository {
  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicate = false;

  final mockAllocation = const SubjectAllocationModel(
    allocationId: 100,
    subjectId: 1,
    subjectCode: 'CS301',
    subjectName: 'Software Engineering',
    facultyId: 18,
    facultyName: 'Alan Turing',
    academicYearId: 7,
    academicYearLabel: '2026-2027',
    sectionId: 10,
    sectionName: 'Section A',
  );

  @override
  Future<List<SubjectAllocationModel>> getAllAllocations() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockAllocation];
  }

  @override
  Future<SubjectAllocationModel> getAllocationById(int id) async {
    if (shouldFail) throw Exception('API Failure');
    return mockAllocation;
  }

  @override
  Future<SubjectAllocationModel> createAllocation(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicate) {
      throw Exception('A subject allocation already exists for this subject, academic year, and section.');
    }
    return mockAllocation;
  }

  @override
  Future<SubjectAllocationModel> updateAllocation(int id, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicate) {
      throw Exception('A subject allocation already exists for this subject, academic year, and section.');
    }
    return mockAllocation;
  }

  @override
  Future<void> deleteAllocation(int id) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('This subject allocation cannot be deleted because attendance sessions or records are associated with it.');
    }
  }
}

void main() {
  group('Admin Section and Subject Allocation Model Serialization Tests', () {
    test('AdminSectionModel JSON Serialization', () {
      const section = AdminSectionModel(
        sectionId: 10,
        sectionName: 'Section A',
        courseId: 2,
        courseCode: 'BSC-CS',
      );
      final json = section.toJson();
      expect(json['sectionId'], 10);
      expect(json['sectionName'], 'Section A');

      final parsed = AdminSectionModel.fromJson(json);
      expect(parsed.courseCode, 'BSC-CS');
    });

    test('SubjectAllocationModel JSON Parsing', () {
      final json = {
        'allocationId': 100,
        'subjectId': 1,
        'subjectCode': 'CS301',
        'subjectName': 'Software Engineering',
        'facultyId': 18,
        'facultyName': 'Alan Turing',
        'academicYearId': 7,
        'academicYearLabel': '2026-2027',
        'sectionId': 10,
        'sectionName': 'Section A',
      };
      final parsed = SubjectAllocationModel.fromJson(json);
      expect(parsed.allocationId, 100);
      expect(parsed.facultyName, 'Alan Turing');
    });
  });

  group('Admin Subject Allocation & Section Riverpod Provider Tests', () {
    late FakeAdminSubjectAllocationRepository fakeAllocationRepo;
    late ProviderContainer container;

    setUp(() {
      fakeAllocationRepo = FakeAdminSubjectAllocationRepository();
      container = ProviderContainer(
        overrides: [
          adminSubjectAllocationRepositoryProvider.overrideWithValue(fakeAllocationRepo),
          adminSectionRepositoryProvider.overrideWithValue(FakeAdminSectionRepository()),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Loads initial subject allocations and sections list', () async {
      final list = await container.read(adminSubjectAllocationListProvider.future);
      expect(list.length, 1);
      expect(list[0].subjectCode, 'CS301');

      final sections = await container.read(adminSectionListProvider.future);
      expect(sections.length, 1);
      expect(sections[0].sectionName, 'Section A');
    });

    test('Handles error states during load', () async {
      fakeAllocationRepo.shouldFail = true;
      await container.read(adminSubjectAllocationListProvider.notifier).refresh();
      final state = container.read(adminSubjectAllocationListProvider);
      expect(state.hasError, true);
    });

    test('Creates subject allocation successfully in local state', () async {
      await container.read(adminSubjectAllocationListProvider.future);
      await container.read(adminSubjectAllocationListProvider.notifier).createAllocation({
        'subjectId': 1,
        'facultyId': 18,
        'academicYearId': 7,
        'sectionId': 10,
      });

      final state = container.read(adminSubjectAllocationListProvider);
      expect(state.value!.length, 2);
    });

    test('Handles create duplicate error', () async {
      await container.read(adminSubjectAllocationListProvider.future);
      fakeAllocationRepo.shouldFailDuplicate = true;

      expect(
        () => container.read(adminSubjectAllocationListProvider.notifier).createAllocation({
          'subjectId': 1,
          'facultyId': 18,
          'academicYearId': 7,
          'sectionId': 10,
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Deletes subject allocation successfully', () async {
      await container.read(adminSubjectAllocationListProvider.future);
      await container.read(adminSubjectAllocationListProvider.notifier).deleteAllocation(100);

      final state = container.read(adminSubjectAllocationListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete allocation dependency failure', () async {
      await container.read(adminSubjectAllocationListProvider.future);
      fakeAllocationRepo.shouldFailDeleteDependency = true;

      expect(
        () => container.read(adminSubjectAllocationListProvider.notifier).deleteAllocation(100),
        throwsA(isA<Exception>()),
      );

      final state = container.read(adminSubjectAllocationListProvider);
      expect(state.value!.length, 1);
      expect(state.value![0].allocationId, 100);
    });
  });
}
