import 'package:flutter/material.dart';

class AdminSubjectDeleteDialog extends StatefulWidget {
  final String subjectName;
  final Future<void> Function() onDelete;

  const AdminSubjectDeleteDialog({
    super.key,
    required this.subjectName,
    required this.onDelete,
  });

  @override
  State<AdminSubjectDeleteDialog> createState() => _AdminSubjectDeleteDialogState();
}

class _AdminSubjectDeleteDialogState extends State<AdminSubjectDeleteDialog> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Subject?'),
      content: Text(
        'Are you sure you want to delete ${widget.subjectName}? This action cannot be undone and will delete the subject record.',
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
                            'Unable to delete subject: ${e.toString().replaceAll('Exception: ', '')}',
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
