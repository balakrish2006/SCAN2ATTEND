import 'package:flutter/material.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../data/models/admin_academic_year_model.dart';

class AdminAcademicYearForm extends StatefulWidget {
  final AdminAcademicYearModel? academicYear; // Null in add mode
  final Future<void> Function(Map<String, dynamic> data) onSubmit;

  const AdminAcademicYearForm({
    super.key,
    this.academicYear,
    required this.onSubmit,
  });

  @override
  State<AdminAcademicYearForm> createState() => _AdminAcademicYearFormState();
}

class _AdminAcademicYearFormState extends State<AdminAcademicYearForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _startYearController;
  late final TextEditingController _endYearController;
  late final TextEditingController _labelController;
  late bool _isCurrent;
  bool _isSaving = false;

  bool get isEditMode => widget.academicYear != null;

  @override
  void initState() {
    super.initState();
    _startYearController = TextEditingController(
      text: widget.academicYear?.startYear.toString() ?? '',
    );
    _endYearController = TextEditingController(
      text: widget.academicYear?.endYear.toString() ?? '',
    );
    _labelController = TextEditingController(
      text: widget.academicYear?.label ?? '',
    );
    _isCurrent = widget.academicYear?.isCurrent ?? false;

    // Listen to start year changes to auto-suggest end year & label
    _startYearController.addListener(_onStartYearChanged);
  }

  @override
  void dispose() {
    _startYearController.removeListener(_onStartYearChanged);
    _startYearController.dispose();
    _endYearController.dispose();
    _labelController.dispose();
    super.dispose();
  }

  void _onStartYearChanged() {
    if (isEditMode) return; // Do not auto-fill when editing
    final startVal = int.tryParse(_startYearController.text);
    if (startVal != null && startVal > 1900 && startVal < 2100) {
      final endVal = startVal + 1;
      _endYearController.text = endVal.toString();
      _labelController.text = '$startVal-$endVal';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'EDIT ACADEMIC YEAR' : 'CREATE ACADEMIC YEAR'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSectionTitle(theme, 'Academic Year Specifications'),
                const SizedBox(height: AppSpacing.md),
                
                TextFormField(
                  controller: _startYearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Start Year *',
                    prefixIcon: Icon(Icons.date_range),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Start year is required';
                    }
                    final year = int.tryParse(value);
                    if (year == null) {
                      return 'Please enter a valid number';
                    }
                    if (year < 1900 || year > 2100) {
                      return 'Year must be between 1900 and 2100';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),

                TextFormField(
                  controller: _endYearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'End Year *',
                    prefixIcon: Icon(Icons.date_range_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'End year is required';
                    }
                    final endYear = int.tryParse(value);
                    final startYear = int.tryParse(_startYearController.text);
                    if (endYear == null) {
                      return 'Please enter a valid number';
                    }
                    if (startYear != null && endYear != startYear + 1) {
                      return 'End year must be start year + 1';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),

                TextFormField(
                  controller: _labelController,
                  decoration: const InputDecoration(
                    labelText: 'Label *',
                    prefixIcon: Icon(Icons.label_outline),
                    hintText: 'e.g. 2026-2027',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Label is required';
                    }
                    if (value.length > 20) {
                      return 'Cannot exceed 20 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),

                SwitchListTile(
                  title: const Text('Current Academic Year'),
                  subtitle: const Text('Set this as the active session across the platform'),
                  value: _isCurrent,
                  onChanged: (val) {
                    setState(() {
                      _isCurrent = val;
                    });
                  },
                  secondary: const Icon(Icons.star_outline),
                ),
                const SizedBox(height: AppSpacing.xl),

                AppButton(
                  text: _isSaving
                      ? 'Saving...'
                      : (isEditMode ? 'SAVE CHANGES' : 'CREATE ACADEMIC YEAR'),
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
        'startYear': int.parse(_startYearController.text.trim()),
        'endYear': int.parse(_endYearController.text.trim()),
        'label': _labelController.text.trim(),
        'isCurrent': _isCurrent,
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
