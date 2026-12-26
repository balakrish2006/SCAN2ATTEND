import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_subject_model.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_semester_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_subject_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_subject_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_subject_provider.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_semester_provider.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_semester_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_semester_repository_impl.dart';

class FakeAdminSemesterRepository implements AdminSemesterRepository {
  @override
  Future<List<AdminSemesterModel>> getAllSemesters() async {
    return const [
      AdminSemesterModel(
        semesterId: 3,
        semesterNumber: 3,
        semesterLabel: 'Semester 3',
      )
    ];
  }

  @override
  Future<AdminSemesterModel> getSemesterById(int semesterId) async {
    throw UnimplementedError();
  }

  @override
  Future<AdminSemesterModel> createSemester(Map<String, dynamic> data) async {
    throw UnimplementedError();
  }

  @override
  Future<AdminSemesterModel> updateSemester(int semesterId, Map<String, dynamic> data) async {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteSemester(int semesterId) async {
    throw UnimplementedError();
  }
}

class FakeAdminSubjectRepository implements AdminSubjectRepository {

  bool shouldFail = false;
  bool shouldFailDeleteDependency = false;
  bool shouldFailDuplicateCode = false;

  final mockSubject = const AdminSubjectModel(
    subjectId: 1,
    courseId: 1,
    courseCode: 'BSC-CS',
    subjectName: 'Data Structures',
    subjectCode: 'CS301',
    semesterId: 3,
    semesterNumber: 3,
  );

  final mockSemester = const AdminSemesterModel(
    semesterId: 3,
    semesterNumber: 3,
    semesterLabel: 'Semester 3',
  );

  @override
  Future<List<AdminSubjectModel>> getAllSubjects() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockSubject];
  }

  @override
  Future<AdminSubjectModel> getSubjectById(int subjectId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSubject;
  }

  @override
  Future<AdminSubjectModel> createSubject(Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDuplicateCode) throw Exception('Subject code already exists');
    return AdminSubjectModel(
      subjectId: 2,
      courseId: data['courseId'] as int,
      courseCode: 'BSC-CS',
      subjectName: data['subjectName'] as String,
      subjectCode: data['subjectCode'] as String,
      semesterId: data['semesterId'] as int,
      semesterNumber: 3,
    );
  }

  @override
  Future<AdminSubjectModel> updateSubject(int subjectId, Map<String, dynamic> data) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSubject.copyWith(
      subjectName: data['subjectName'] as String,
      subjectCode: data['subjectCode'] as String,
      courseId: data['courseId'] as int,
      semesterId: data['semesterId'] as int,
    );
  }

  @override
  Future<void> deleteSubject(int subjectId) async {
    if (shouldFail) throw Exception('API Failure');
    if (shouldFailDeleteDependency) {
      throw Exception('Unable to delete subject because it is referenced by existing allocations.');
    }
  }

  @override
  Future<List<AdminSemesterModel>> getAllSemesters() async {
    if (shouldFail) throw Exception('API Failure');
    return [mockSemester];
  }
}

void main() {
  group('Admin Subject Model Serialization Tests', () {
    test('AdminSubjectModel JSON Serialization', () {
      const subject = AdminSubjectModel(
        subjectId: 1,
        courseId: 1,
        courseCode: 'BSC-CS',
        subjectName: 'Data Structures',
        subjectCode: 'CS301',
        semesterId: 3,
        semesterNumber: 3,
      );
      final json = subject.toJson();
      expect(json['subjectId'], 1);
      expect(json['subjectName'], 'Data Structures');

      final parsed = AdminSubjectModel.fromJson(json);
      expect(parsed.subjectCode, 'CS301');
    });

    test('AdminSemesterModel JSON Serialization', () {
      const semester = AdminSemesterModel(
        semesterId: 3,
        semesterNumber: 3,
        semesterLabel: 'Semester 3',
      );
      final json = semester.toJson();
      expect(json['semesterId'], 3);
      expect(json['semesterLabel'], 'Semester 3');

      final parsed = AdminSemesterModel.fromJson(json);
      expect(parsed.semesterNumber, 3);
    });
  });

  group('Admin Subject Riverpod Provider Tests', () {
    late FakeAdminSubjectRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminSubjectRepository();
      container = ProviderContainer(
        overrides: [
          adminSubjectRepositoryProvider.overrideWithValue(fakeRepo),
          adminSemesterRepositoryProvider.overrideWithValue(FakeAdminSemesterRepository()),
        ],
      );
    });


    tearDown(() {
      container.dispose();
    });

    test('Loads initial subject and semester list', () async {
      final list = await container.read(adminSubjectListProvider.future);
      expect(list.length, 1);
      expect(list[0].subjectCode, 'CS301');

      final sems = await container.read(adminSemesterListProvider.future);
      expect(sems.length, 1);
      expect(sems[0].semesterLabel, 'Semester 3');
    });

    test('Handles error states during load', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminSubjectListProvider.notifier).refresh();
      final state = container.read(adminSubjectListProvider);
      expect(state.hasError, true);
    });

    test('Creates subject successfully in local state', () async {
      await container.read(adminSubjectListProvider.future);
      
      await container.read(adminSubjectListProvider.notifier).createSubject({
        'subjectName': 'Algorithms',
        'subjectCode': 'CS302',
        'courseId': 1,
        'semesterId': 3,
      });
      
      final state = container.read(adminSubjectListProvider);
      expect(state.value!.length, 2);
      expect(state.value![1].subjectCode, 'CS302');
    });

    test('Handles create subject duplicate error', () async {
      await container.read(adminSubjectListProvider.future);
      fakeRepo.shouldFailDuplicateCode = true;
      
      expect(
        () => container.read(adminSubjectListProvider.notifier).createSubject({
          'subjectName': 'Data Structures',
          'subjectCode': 'CS301',
          'courseId': 1,
          'semesterId': 3,
        }),
        throwsA(isA<Exception>()),
      );
    });

    test('Updates subject successfully in local state', () async {
      await container.read(adminSubjectListProvider.future);
      
      await container.read(adminSubjectListProvider.notifier).updateSubject(
        1,
        {
          'subjectName': 'Data Structures Updated',
          'subjectCode': 'CS301U',
          'courseId': 1,
          'semesterId': 3,
        },
      );
      
      final state = container.read(adminSubjectListProvider);
      expect(state.value![0].subjectName, 'Data Structures Updated');
      expect(state.value![0].subjectCode, 'CS301U');
    });

    test('Deletes subject successfully', () async {
      await container.read(adminSubjectListProvider.future);
      
      await container.read(adminSubjectListProvider.notifier).deleteSubject(1);
      
      final state = container.read(adminSubjectListProvider);
      expect(state.value!.length, 0);
    });

    test('Handles delete subject failure (Dependency rejection)', () async {
      await container.read(adminSubjectListProvider.future);
      fakeRepo.shouldFailDeleteDependency = true;
      
      expect(
        () => container.read(adminSubjectListProvider.notifier).deleteSubject(1),
        throwsA(isA<Exception>()),
      );
      
      final state = container.read(adminSubjectListProvider);
      expect(state.value!.length, 1);
      expect(state.value![0].subjectCode, 'CS301');
    });
  });
}
