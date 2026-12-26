import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_student_provider.dart';
import '../../data/models/admin_student_model.dart';
import '../../data/models/admin_course_model.dart';

class AdminStudentForm extends ConsumerStatefulWidget {
  final AdminStudentModel? student; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminStudentForm({
    super.key,
    this.student,
    required this.onSubmit,
  });

  @override
  ConsumerState<AdminStudentForm> createState() => _AdminStudentFormState();
}

class _AdminStudentFormState extends ConsumerState<AdminStudentForm> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _registerNumberController;
  
  int? _selectedCourseId;
  bool _isSaving = false;

  bool get isEditMode => widget.student != null;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.student?.email ?? '');
    _passwordController = TextEditingController();
    _firstNameController = TextEditingController(text: widget.student?.firstName ?? '');
    _lastNameController = TextEditingController(text: widget.student?.lastName ?? '');
    _phoneController = TextEditingController();
    _registerNumberController = TextEditingController(text: widget.student?.registerNumber ?? '');
    _selectedCourseId = widget.student?.courseId;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _registerNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(adminCoursesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT STUDENT' : 'REGISTER STUDENT'),
      ),
      body: SafeArea(
        child: coursesAsync.when(
          data: (courses) => _buildFormContent(courses, theme),
          error: (err, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: AppSpacing.md),
                Text('Error loading courses: $err', textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  text: 'Retry',
                  onPressed: () => ref.read(adminCoursesProvider.notifier).refresh(),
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

  Widget _buildFormContent(List<AdminCourseModel> courses, ThemeData theme) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isEditMode) ...[
              // Account Credentials Section
              _buildSectionTitle(theme, 'Account Credentials'),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address *',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Email is required';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Invalid email format';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password *',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),

              // Personal Information Section
              _buildSectionTitle(theme, 'Personal Details'),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _firstNameController,
                decoration: const InputDecoration(
                  labelText: 'First Name *',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty ? 'First name is required' : null,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _lastNameController,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // Academic Information Section
            _buildSectionTitle(theme, 'Academic Information'),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _registerNumberController,
              decoration: const InputDecoration(
                labelText: 'Register Number *',
                prefixIcon: Icon(Icons.numbers_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Register number is required';
                }
                if (value.length > 30) {
                  return 'Cannot exceed 30 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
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
            const SizedBox(height: AppSpacing.xl),

            // Save Action button
            AppButton(
              text: _isSaving
                  ? 'Saving...'
                  : (isEditMode ? 'SAVE CHANGES' : 'REGISTER STUDENT'),
              onPressed: _isSaving ? null : () => _submitForm(courses),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
    );
  }

  Future<void> _submitForm(List<AdminCourseModel> courses) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      if (isEditMode) {
        // Edit mode: only student details
        final payload = {
          'userId': widget.student!.userId,
          'registerNumber': _registerNumberController.text.trim(),
          'courseId': _selectedCourseId!,
        };
        await widget.onSubmit(payload);
      } else {
        // Add mode: register student payload DTO matching backend
        final payload = {
          'user': {
            'email': _emailController.text.trim(),
            'password': _passwordController.text,
            'role': 'STUDENT',
            'firstName': _firstNameController.text.trim(),
            'lastName': _lastNameController.text.trim(),
            'phoneNumber': _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
            'status': true,
          },
          'student': {
            'userId': 0, // Mock id required for DTO validation
            'registerNumber': _registerNumberController.text.trim(),
            'courseId': _selectedCourseId!,
          }
        };
        await widget.onSubmit(payload);
      }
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
            content: Text(e.toString()),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}
