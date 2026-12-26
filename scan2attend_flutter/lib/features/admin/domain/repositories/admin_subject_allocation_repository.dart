import '../../../faculty/data/models/subject_allocation_model.dart';

abstract class AdminSubjectAllocationRepository {
  Future<List<SubjectAllocationModel>> getAllAllocations();
  Future<SubjectAllocationModel> getAllocationById(int id);
  Future<SubjectAllocationModel> createAllocation(Map<String, dynamic> data);
  Future<SubjectAllocationModel> updateAllocation(int id, Map<String, dynamic> data);
  Future<void> deleteAllocation(int id);
}
