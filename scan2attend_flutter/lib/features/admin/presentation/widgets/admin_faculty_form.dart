import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_faculty_provider.dart';
import '../../data/models/admin_faculty_model.dart';
import '../../data/models/admin_department_model.dart';

class AdminFacultyForm extends ConsumerStatefulWidget {
  final AdminFacultyModel? faculty; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminFacultyForm({
    super.key,
    this.faculty,
    required this.onSubmit,
  });

  @override
  ConsumerState<AdminFacultyForm> createState() => _AdminFacultyFormState();
}

class _AdminFacultyFormState extends ConsumerState<AdminFacultyForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _employeeIdController;
  late final TextEditingController _designationController;

  int? _selectedDepartmentId;
  bool _isSaving = false;

  bool get isEditMode => widget.faculty != null;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.faculty?.email ?? '');
    _passwordController = TextEditingController();
    _firstNameController = TextEditingController(text: widget.faculty?.firstName ?? '');
    _lastNameController = TextEditingController(text: widget.faculty?.lastName ?? '');
    _phoneController = TextEditingController();
    _employeeIdController = TextEditingController(text: widget.faculty?.employeeId ?? '');
    _designationController = TextEditingController(text: widget.faculty?.designation ?? '');
    _selectedDepartmentId = widget.faculty?.departmentId;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _employeeIdController.dispose();
    _designationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final departmentsAsync = ref.watch(adminDepartmentsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT FACULTY' : 'REGISTER FACULTY'),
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
                  onPressed: () => ref.read(adminDepartmentsProvider.notifier).refresh(),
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

            // Professional Details Section
            _buildSectionTitle(theme, 'Professional Information'),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _employeeIdController,
              decoration: const InputDecoration(
                labelText: 'Employee ID *',
                prefixIcon: Icon(Icons.badge_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Employee ID is required';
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
            TextFormField(
              controller: _designationController,
              decoration: const InputDecoration(
                labelText: 'Designation',
                prefixIcon: Icon(Icons.work_outline),
              ),
              validator: (value) {
                if (value != null && value.length > 50) {
                  return 'Cannot exceed 50 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.xl),

            // Save Action button
            AppButton(
              text: _isSaving
                  ? 'Saving...'
                  : (isEditMode ? 'SAVE CHANGES' : 'REGISTER FACULTY'),
              onPressed: _isSaving ? null : () => _submitForm(departments),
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

  Future<void> _submitForm(List<AdminDepartmentModel> departments) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      if (isEditMode) {
        // Edit mode: only fields allowed by backend
        final payload = {
          'userId': widget.faculty!.userId,
          'employeeId': _employeeIdController.text.trim(),
          'departmentId': _selectedDepartmentId!,
          'designation': _designationController.text.trim().isEmpty ? null : _designationController.text.trim(),
        };
        await widget.onSubmit(payload);
      } else {
        // Add mode: register faculty DTO
        final payload = {
          'user': {
            'email': _emailController.text.trim(),
            'password': _passwordController.text,
            'role': 'FACULTY',
            'firstName': _firstNameController.text.trim(),
            'lastName': _lastNameController.text.trim(),
            'phoneNumber': _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
            'status': true,
          },
          'faculty': {
            'userId': 0,
            'employeeId': _employeeIdController.text.trim(),
            'departmentId': _selectedDepartmentId!,
            'designation': _designationController.text.trim().isEmpty ? null : _designationController.text.trim(),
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
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}
