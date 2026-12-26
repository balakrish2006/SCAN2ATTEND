import 'package:flutter/material.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../data/models/admin_department_model.dart';

class AdminDepartmentForm extends StatefulWidget {
  final AdminDepartmentModel? department; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminDepartmentForm({
    super.key,
    this.department,
    required this.onSubmit,
  });

  @override
  State<AdminDepartmentForm> createState() => _AdminDepartmentFormState();
}

class _AdminDepartmentFormState extends State<AdminDepartmentForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  bool _isSaving = false;

  bool get isEditMode => widget.department != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.department?.departmentName ?? '');
    _codeController = TextEditingController(text: widget.department?.departmentCode ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT DEPARTMENT' : 'CREATE DEPARTMENT'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSectionTitle(theme, 'Department Specifications'),
                const SizedBox(height: AppSpacing.md),
                
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Department Name *',
                    prefixIcon: Icon(Icons.corporate_fare_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Department name is required';
                    }
                    if (value.length > 100) {
                      return 'Cannot exceed 100 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                
                TextFormField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'Department Code *',
                    prefixIcon: Icon(Icons.code_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Department code is required';
                    }
                    if (value.length > 20) {
                      return 'Cannot exceed 20 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),

                // Save Action button
                AppButton(
                  text: _isSaving
                      ? 'Saving...'
                      : (isEditMode ? 'SAVE CHANGES' : 'CREATE DEPARTMENT'),
                  onPressed: _isSaving ? null : _submitForm,
                  style: AppButtonStyle.primary,
                ),
              ],
            ),
          ),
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

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final payload = {
        'departmentName': _nameController.text.trim(),
        'departmentCode': _codeController.text.trim().toUpperCase(),
      };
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
