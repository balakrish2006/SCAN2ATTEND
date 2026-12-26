import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_course_provider.dart';
import '../providers/admin_semester_provider.dart';


import '../../data/models/admin_subject_model.dart';
import '../../data/models/admin_course_model.dart';
import '../../data/models/admin_semester_model.dart';

class AdminSubjectForm extends ConsumerStatefulWidget {
  final AdminSubjectModel? subject; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminSubjectForm({
    super.key,
    this.subject,
    required this.onSubmit,
  });

  @override
  ConsumerState<AdminSubjectForm> createState() => _AdminSubjectFormState();
}

class _AdminSubjectFormState extends ConsumerState<AdminSubjectForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _subjectCodeController;
  late final TextEditingController _subjectNameController;
  int? _selectedCourseId;
  int? _selectedSemesterId;
  bool _isSaving = false;

  bool get isEditMode => widget.subject != null;

  @override
  void initState() {
    super.initState();
    _subjectCodeController = TextEditingController(text: widget.subject?.subjectCode ?? '');
    _subjectNameController = TextEditingController(text: widget.subject?.subjectName ?? '');
    _selectedCourseId = widget.subject?.courseId;
    _selectedSemesterId = widget.subject?.semesterId;
  }

  @override
  void dispose() {
    _subjectCodeController.dispose();
    _subjectNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(adminCourseListProvider);
    final semestersAsync = ref.watch(adminSemesterListProvider);
    final theme = Theme.of(context);

    // We need both courses and semesters to render the form content
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT SUBJECT' : 'ADD SUBJECT'),
      ),
      body: SafeArea(
        child: coursesAsync.when(
          data: (courses) => semestersAsync.when(
            data: (semesters) => _buildFormContent(courses, semesters, theme),
            error: (err, _) => _buildErrorState('Error loading semesters: $err', () => ref.read(adminSemesterListProvider.notifier).refresh()),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
          error: (err, _) => _buildErrorState('Error loading courses: $err', () => ref.read(adminCourseListProvider.notifier).refresh()),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  Widget _buildErrorState(String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: AppSpacing.md),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            text: 'Retry',
            onPressed: onRetry,
            style: AppButtonStyle.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildFormContent(
    List<AdminCourseModel> courses,
    List<AdminSemesterModel> semesters,
    ThemeData theme,
  ) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Subject Code
          TextFormField(
            controller: _subjectCodeController,
            decoration: const InputDecoration(
              labelText: 'Subject Code *',
              prefixIcon: Icon(Icons.code),
            ),
            textCapitalization: TextCapitalization.characters,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Subject code is required';
              }
              if (value.length > 20) {
                return 'Cannot exceed 20 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Subject Name
          TextFormField(
            controller: _subjectNameController,
            decoration: const InputDecoration(
              labelText: 'Subject Name *',
              prefixIcon: Icon(Icons.menu_book),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Subject name is required';
              }
              if (value.length > 100) {
                return 'Cannot exceed 100 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),

          // Course Dropdown
          DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: _selectedCourseId,
            decoration: const InputDecoration(
              labelText: 'Select Course *',
              prefixIcon: Icon(Icons.school_outlined),
            ),
            items: courses.map((course) {
              return DropdownMenuItem<int>(
                value: course.courseId,
                child: Text(
                  '${course.courseCode} — ${course.courseName}',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              );
            }).toList(),
            onChanged: (val) {
              setState(() {
                _selectedCourseId = val;
              });
            },
            validator: (value) => value == null ? 'Course is required' : null,
          ),
          const SizedBox(height: AppSpacing.md),

          // Semester Dropdown
          DropdownButtonFormField<int>(
            isExpanded: true,
            initialValue: _selectedSemesterId,
            decoration: const InputDecoration(
              labelText: 'Select Semester *',
              prefixIcon: Icon(Icons.calendar_view_day_outlined),
            ),
            items: semesters.map((sem) {
              return DropdownMenuItem<int>(
                value: sem.semesterId,
                child: Text(
                  sem.semesterLabel,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              );
            }).toList(),
            onChanged: (val) {
              setState(() {
                _selectedSemesterId = val;
              });
            },
            validator: (value) => value == null ? 'Semester is required' : null,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Submit Button
          AppButton(
            text: _isSaving
                ? 'Saving...'
                : (isEditMode ? 'SAVE CHANGES' : 'CREATE SUBJECT'),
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
      'subjectCode': _subjectCodeController.text.trim().toUpperCase(),
      'subjectName': _subjectNameController.text.trim(),
      'courseId': _selectedCourseId!,
      'semesterId': _selectedSemesterId!,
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
