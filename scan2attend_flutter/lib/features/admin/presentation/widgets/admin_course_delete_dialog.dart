import 'package:flutter/material.dart';

class AdminCourseDeleteDialog extends StatefulWidget {
  final String courseName;
  final Future<void> Function() onDelete;

  const AdminCourseDeleteDialog({
    super.key,
    required this.courseName,
    required this.onDelete,
  });

  @override
  State<AdminCourseDeleteDialog> createState() => _AdminCourseDeleteDialogState();
}

class _AdminCourseDeleteDialogState extends State<AdminCourseDeleteDialog> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Course?'),
      content: Text(
        'Are you sure you want to delete ${widget.courseName}? This action cannot be undone and will delete the course record.',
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
                        SnackBar(
                           content: Text(
                            'Unable to delete course: ${e.toString().replaceAll('Exception: ', '')}',
                          ),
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
