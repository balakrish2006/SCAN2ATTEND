import 'package:flutter/material.dart';

class AdminStudentDeleteDialog extends StatefulWidget {
  final String studentName;
  final Future<void> Function() onDelete;

  const AdminStudentDeleteDialog({
    super.key,
    required this.studentName,
    required this.onDelete,
  });

  @override
  State<AdminStudentDeleteDialog> createState() => _AdminStudentDeleteDialogState();
}

class _AdminStudentDeleteDialogState extends State<AdminStudentDeleteDialog> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Student?'),
      content: Text(
        'Are you sure you want to delete ${widget.studentName}? This action cannot be undone and will delete their user profile permanently.',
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: ${e.toString()}')),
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
