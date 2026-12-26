import 'package:flutter/material.dart';

class AdminDepartmentDeleteDialog extends StatefulWidget {
  final String departmentName;
  final Future<void> Function() onDelete;

  const AdminDepartmentDeleteDialog({
    super.key,
    required this.departmentName,
    required this.onDelete,
  });

  @override
  State<AdminDepartmentDeleteDialog> createState() => _AdminDepartmentDeleteDialogState();
}

class _AdminDepartmentDeleteDialogState extends State<AdminDepartmentDeleteDialog> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Department?'),
      content: Text(
        'Are you sure you want to delete ${widget.departmentName}? This action cannot be undone and will delete the department record.',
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
                            'Unable to delete department: ${e.toString().replaceAll('Exception: ', '')}',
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
