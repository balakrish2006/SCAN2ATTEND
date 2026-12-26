import 'package:flutter/material.dart';

class AdminAcademicYearDeleteDialog extends StatefulWidget {
  final String label;
  final Future<void> Function() onDelete;

  const AdminAcademicYearDeleteDialog({
    super.key,
    required this.label,
    required this.onDelete,
  });

  @override
  State<AdminAcademicYearDeleteDialog> createState() => _AdminAcademicYearDeleteDialogState();
}

class _AdminAcademicYearDeleteDialogState extends State<AdminAcademicYearDeleteDialog> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Academic Year?'),
      content: Text(
        'Are you sure you want to delete ${widget.label}? This action cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: _isDeleting ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _isDeleting
              ? null
              : () async {
                  setState(() {
                    _isDeleting = true;
                  });
                  try {
                    await widget.onDelete();
                    if (context.mounted) {
                      Navigator.pop(context, true);
                    }
                  } catch (e) {
                    if (mounted) {
                      setState(() {
                        _isDeleting = false;
                      });
                    }
                    if (context.mounted) {
                      final errorStr = e.toString().toLowerCase();
                      String displayError = 'Unable to delete academic year: ${e.toString().replaceAll('Exception: ', '')}';
                      if (errorStr.contains('foreign key') ||
                          errorStr.contains('constraint') ||
                          errorStr.contains('restrict') ||
                          errorStr.contains('dependency') ||
                          errorStr.contains('referenced') ||
                          errorStr.contains('conflict') ||
                          errorStr.contains('500') ||
                          errorStr.contains('409')) {
                        displayError = 'Academic year cannot be deleted because it is being used by existing academic records.';
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(displayError),
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                      );
                    }
                  }
                },
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: _isDeleting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Delete'),
        ),
      ],
    );
  }
}
