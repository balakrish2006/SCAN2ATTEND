import '../../data/models/admin_section_model.dart';

abstract class AdminSectionRepository {
  Future<List<AdminSectionModel>> getAllSections();
}
