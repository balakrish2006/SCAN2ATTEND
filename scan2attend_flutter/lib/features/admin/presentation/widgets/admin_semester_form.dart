import 'package:flutter/material.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../data/models/admin_semester_model.dart';

class AdminSemesterForm extends StatefulWidget {
  final AdminSemesterModel? semester; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminSemesterForm({
    super.key,
    this.semester,
    required this.onSubmit,
  });

  @override
  State<AdminSemesterForm> createState() => _AdminSemesterFormState();
}

class _AdminSemesterFormState extends State<AdminSemesterForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _numberController;
  late final TextEditingController _labelController;
  bool _isSaving = false;

  bool get isEditMode => widget.semester != null;

  @override
  void initState() {
    super.initState();
    _numberController = TextEditingController(
      text: widget.semester?.semesterNumber.toString() ?? '',
    );
    _labelController = TextEditingController(
      text: widget.semester?.semesterLabel ?? '',
    );
  }

  @override
  void dispose() {
    _numberController.dispose();
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT SEMESTER' : 'CREATE SEMESTER'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSectionTitle(theme, 'Semester Specifications'),
                const SizedBox(height: AppSpacing.md),

                TextFormField(
                  controller: _numberController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Semester Number *',
                    prefixIcon: Icon(Icons.pin),
                    hintText: 'Between 1 and 12',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Semester number is required';
                    }
                    final num = int.tryParse(value);
                    if (num == null) {
                      return 'Please enter a valid number';
                    }
                    if (num < 1 || num > 12) {
                      return 'Semester number must be between 1 and 12';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),

                TextFormField(
                  controller: _labelController,
                  decoration: const InputDecoration(
                    labelText: 'Semester Label *',
                    prefixIcon: Icon(Icons.label_outline),
                    hintText: 'e.g. Semester 1',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Semester label is required';
                    }
                    if (value.length > 20) {
                      return 'Cannot exceed 20 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),

                AppButton(
                  text: _isSaving
                      ? 'Saving...'
                      : (isEditMode ? 'SAVE CHANGES' : 'CREATE SEMESTER'),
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
        'semesterNumber': int.parse(_numberController.text.trim()),
        'semesterLabel': _labelController.text.trim(),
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
