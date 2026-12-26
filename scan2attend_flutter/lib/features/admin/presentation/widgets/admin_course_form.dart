import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_department_provider.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/models/admin_department_model.dart';

class AdminCourseForm extends ConsumerStatefulWidget {
  final AdminCourseModel? course; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminCourseForm({
    super.key,
    this.course,
    required this.onSubmit,
  });

  @override
  ConsumerState<AdminCourseForm> createState() => _AdminCourseFormState();
}

class _AdminCourseFormState extends ConsumerState<AdminCourseForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _courseCodeController;
  late final TextEditingController _courseNameController;
  int? _selectedDepartmentId;
  int _selectedSemesters = 8;
  bool _isSaving = false;

  bool get isEditMode => widget.course != null;

  @override
  void initState() {
    super.initState();
    _courseCodeController = TextEditingController(text: widget.course?.courseCode ?? '');
    _courseNameController = TextEditingController(text: widget.course?.courseName ?? '');
    _selectedDepartmentId = widget.course?.departmentId;
    _selectedSemesters = widget.course?.durationSemesters ?? 8;
  }

  @override
  void dispose() {
    _courseCodeController.dispose();
    _courseNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final departmentsAsync = ref.watch(adminDepartmentListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT COURSE' : 'ADD COURSE'),
      ),
      body: SafeArea(
        child: departmentsAsync.when(
          data: (departments) => _buildFormContent(departments, theme),
          error: (err, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: AppSpacing.md),
                Text('Error loading departments: $err', textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  text: 'Retry',
                  onPressed: () => ref.read(adminDepartmentListProvider.notifier).refresh(),
                  style: AppButtonStyle.primary,
                ),
              ],
            ),
          ),
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }

  Widget _buildFormContent(List<AdminDepartmentModel> departments, ThemeData theme) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Course Code
          TextFormField(
            controller: _courseCodeController,
            decoration: const InputDecoration(
              labelText: 'Course Code *',
              prefixIcon: Icon(Icons.code),
            ),
            textCapitalization: TextCapitalization.characters,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Course code is required';
              }
              if (value.length > 20) {
                return 'Cannot exceed 20 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Course Name
          TextFormField(
            controller: _courseNameController,
            decoration: const InputDecoration(
              labelText: 'Course Name *',
              prefixIcon: Icon(Icons.book_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Course name is required';
              }
              if (value.length > 100) {
                return 'Cannot exceed 100 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Department Dropdown
          DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: _selectedDepartmentId,
            decoration: const InputDecoration(
              labelText: 'Select Department *',
              prefixIcon: Icon(Icons.corporate_fare_outlined),
            ),
            items: departments.map((dept) {
              return DropdownMenuItem<int>(
                value: dept.departmentId,
                child: Text(
                  '${dept.departmentCode} — ${dept.departmentName}',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              );
            }).toList(),
            onChanged: (val) {
              setState(() {
                _selectedDepartmentId = val;
              });
            },
            validator: (value) => value == null ? 'Department is required' : null,
          ),
          const SizedBox(height: AppSpacing.md),

          // Duration Semesters Dropdown
          DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: _selectedSemesters,
            decoration: const InputDecoration(
              labelText: 'Duration (Semesters) *',
              prefixIcon: Icon(Icons.calendar_today_outlined),
            ),
            items: List.generate(12, (index) {
              final semesters = index + 1;
              return DropdownMenuItem<int>(
                value: semesters,
                child: Text('$semesters Semesters'),
              );
            }),
            onChanged: (val) {
              if (val != null) {
                setState(() {
                  _selectedSemesters = val;
                });
              }
            },
            validator: (value) => value == null ? 'Duration is required' : null,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Submit Button
          AppButton(
            text: _isSaving
                ? 'Saving...'
                : (isEditMode ? 'SAVE CHANGES' : 'CREATE COURSE'),
            onPressed: _isSaving ? null : _submitForm,
            style: AppButtonStyle.primary,
          ),
        ],
      ),
    );
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final payload = {
      'courseCode': _courseCodeController.text.trim().toUpperCase(),
      'courseName': _courseNameController.text.trim(),
      'departmentId': _selectedDepartmentId!,
      'durationSemesters': _selectedSemesters,
    };

    try {
      await widget.onSubmit(payload);
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}
