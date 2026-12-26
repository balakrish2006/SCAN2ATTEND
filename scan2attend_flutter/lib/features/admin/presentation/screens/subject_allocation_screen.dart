import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../faculty/data/models/subject_allocation_model.dart';
import '../providers/admin_subject_allocation_provider.dart';
import '../providers/admin_department_provider.dart';
import '../providers/admin_course_provider.dart';
import '../providers/admin_academic_year_provider.dart';
import '../providers/admin_semester_provider.dart';
import '../providers/admin_section_provider.dart';
import '../providers/admin_subject_provider.dart';
import '../providers/admin_faculty_provider.dart';



class SubjectAllocationScreen extends ConsumerStatefulWidget {
  const SubjectAllocationScreen({super.key});

  @override
  ConsumerState<SubjectAllocationScreen> createState() => _SubjectAllocationScreenState();
}

class _SubjectAllocationScreenState extends ConsumerState<SubjectAllocationScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final allocationsAsync = ref.watch(adminSubjectAllocationListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SUBJECT ALLOCATIONS'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAllocationForm(context, null),
        icon: const Icon(Icons.add),
        label: const Text('New Allocation'),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(adminSubjectAllocationListProvider.notifier).refresh(),
          child: Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val.trim().toLowerCase();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by subject, code, faculty, or course...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: AppRadius.control,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: allocationsAsync.when(
                  data: (allocations) {
                    final filtered = allocations.where((a) {
                      if (_searchQuery.isEmpty) return true;
                      return a.subjectName.toLowerCase().contains(_searchQuery) ||
                          a.subjectCode.toLowerCase().contains(_searchQuery) ||
                          a.facultyName.toLowerCase().contains(_searchQuery) ||
                          a.sectionName.toLowerCase().contains(_searchQuery) ||
                          a.academicYearLabel.toLowerCase().contains(_searchQuery);
                    }).toList();

                    if (filtered.isEmpty) {
                      return Center(
                        child: Text(
                          _searchQuery.isEmpty ? 'No subject allocations found.' : 'No matching results.',
                          style: theme.textTheme.bodyLarge,
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                      itemCount: filtered.length,
                      itemBuilder: (context, idx) {
                        final allocation = filtered[idx];
                        return _buildAllocationCard(context, allocation, theme, isDark);
                      },
                    );
                  },
                  error: (err, _) => Center(
                    child: Text('Error: $err', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.error)),
                  ),
                  loading: () => const Center(child: CircularProgressIndicator()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAllocationCard(BuildContext context, SubjectAllocationModel allocation, ThemeData theme, bool isDark) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    allocation.subjectName.toUpperCase(),
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.primaryDark.withValues(alpha: 0.15) : AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    allocation.subjectCode,
                    style: TextStyle(
                      color: isDark ? AppColors.primaryDark : AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: AppSpacing.lg),
            _buildDetailRow(context, 'Faculty Name', allocation.facultyName),
            _buildDetailRow(context, 'Academic Year', allocation.academicYearLabel),
            _buildDetailRow(context, 'Section', allocation.sectionName),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () => _openAllocationForm(context, allocation),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Edit'),
                ),
                const SizedBox(width: AppSpacing.xs),
                TextButton.icon(
                  onPressed: () => _confirmDelete(context, allocation),
                  icon: const Icon(Icons.delete_outline, size: 16),
                  label: const Text('Delete'),
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  void _openAllocationForm(BuildContext context, SubjectAllocationModel? allocation) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _AllocationFormDialog(allocation: allocation),
    );
  }

  void _confirmDelete(BuildContext context, SubjectAllocationModel allocation) {
    showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Allocation?'),
        content: Text('Are you sure you want to delete the allocation of ${allocation.subjectName} for ${allocation.facultyName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    ).then((confirmed) async {
      if (confirmed == true && context.mounted) {
        try {
          await ref.read(adminSubjectAllocationListProvider.notifier).deleteAllocation(allocation.allocationId);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Subject allocation deleted successfully.')),
            );
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(e.toString().replaceAll('Exception: ', '')),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        }
      }
    });
  }
}

class _AllocationFormDialog extends ConsumerStatefulWidget {
  final SubjectAllocationModel? allocation;

  const _AllocationFormDialog({this.allocation});

  @override
  ConsumerState<_AllocationFormDialog> createState() => _AllocationFormDialogState();
}

class _AllocationFormDialogState extends ConsumerState<_AllocationFormDialog> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  int? _selectedDepartmentId;
  int? _selectedCourseId;
  int? _selectedAcademicYearId;
  int? _selectedSemesterId;
  int? _selectedSectionId;
  int? _selectedSubjectId;
  int? _selectedFacultyId;

  @override
  void initState() {
    super.initState();
    if (widget.allocation != null) {
      final a = widget.allocation!;
      // Prepopulate
      _selectedSubjectId = a.subjectId;
      _selectedFacultyId = a.facultyId;
      _selectedAcademicYearId = a.academicYearId;
      _selectedSectionId = a.sectionId;
      
      // Resolve cascading IDs
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final depts = await ref.read(adminDepartmentListProvider.future);
        final courses = await ref.read(adminCourseListProvider.future);
        final subjects = await ref.read(adminSubjectListProvider.future);

        final subject = subjects.firstWhere((sub) => sub.subjectId == a.subjectId);
        final course = courses.firstWhere((c) => c.courseId == subject.courseId);
        final dept = depts.firstWhere((d) => d.departmentId == course.departmentId);

        setState(() {
          _selectedSemesterId = subject.semesterId;
          _selectedCourseId = course.courseId;
          _selectedDepartmentId = dept.departmentId;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final deptsAsync = ref.watch(adminDepartmentListProvider);
    final coursesAsync = ref.watch(adminCourseListProvider);
    final academicYearsAsync = ref.watch(adminAcademicYearListProvider);
    final semestersAsync = ref.watch(adminSemesterListProvider);
    final sectionsAsync = ref.watch(adminSectionListProvider);
    final subjectsAsync = ref.watch(adminSubjectListProvider);
    final facultyAsync = ref.watch(adminFacultyListProvider);

    return AlertDialog(
      title: Text(widget.allocation == null ? 'Create Subject Allocation' : 'Edit Subject Allocation'),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Department
                deptsAsync.when(
                  data: (depts) => DropdownButtonFormField<int>(
                    value: _selectedDepartmentId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Select Department'),
                    items: depts.map((d) => DropdownMenuItem(
                      value: d.departmentId,
                      child: Text(
                        d.departmentName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                      ),
                    )).toList(),
                    onChanged: _isSaving ? null : (val) {
                      setState(() {
                        _selectedDepartmentId = val;
                        // Reset all dependents
                        _selectedCourseId = null;
                        _selectedAcademicYearId = null;
                        _selectedSemesterId = null;
                        _selectedSectionId = null;
                        _selectedSubjectId = null;
                        _selectedFacultyId = null;
                      });
                    },
                    validator: (v) => v == null ? 'Department is required' : null,
                  ),
                  error: (_, __) => const Text('Error loading departments'),
                  loading: () => const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: AppSpacing.sm),

                // 2. Course (Filtered by Department)
                if (_selectedDepartmentId != null)
                  coursesAsync.when(
                    data: (courses) {
                      final filtered = courses.where((c) => c.departmentId == _selectedDepartmentId).toList();
                      return DropdownButtonFormField<int>(
                        key: ValueKey('course_$_selectedDepartmentId'),
                        value: _selectedCourseId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Select Course'),
                        items: filtered.map((c) => DropdownMenuItem(
                          value: c.courseId,
                          child: Text(
                            c.courseName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedCourseId = val;
                            // Reset dependents
                            _selectedSemesterId = null;
                            _selectedSectionId = null;
                            _selectedSubjectId = null;
                          });
                        },
                        validator: (v) => v == null ? 'Course is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading courses'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
                const SizedBox(height: AppSpacing.sm),

                // 3. Academic Year (Loads always once department is selected)
                if (_selectedDepartmentId != null)
                  academicYearsAsync.when(
                    data: (years) {
                      // Autoselect current if available
                      if (_selectedAcademicYearId == null) {
                        final current = years.where((y) => y.isCurrent).toList();
                        if (current.isNotEmpty) {
                          _selectedAcademicYearId = current.first.academicYearId;
                        }
                      }
                      return DropdownButtonFormField<int>(
                        key: ValueKey('academic_year_$_selectedDepartmentId'),
                        value: _selectedAcademicYearId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Select Academic Year'),
                        items: years.map((y) => DropdownMenuItem(
                          value: y.academicYearId,
                          child: Text(
                            '${y.label}${y.isCurrent ? " (Current)" : ""}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedAcademicYearId = val;
                          });
                        },
                        validator: (v) => v == null ? 'Academic year is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading academic years'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
                const SizedBox(height: AppSpacing.sm),

                // 4. Semester (Filtered by Course Duration)
                if (_selectedCourseId != null)
                  semestersAsync.when(
                    data: (semesters) {
                      final course = coursesAsync.value!.firstWhere((c) => c.courseId == _selectedCourseId);
                      final filtered = semesters.where((s) => s.semesterNumber <= course.durationSemesters).toList();
                      return DropdownButtonFormField<int>(
                        key: ValueKey('semester_$_selectedCourseId'),
                        value: _selectedSemesterId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Select Semester'),
                        items: filtered.map((s) => DropdownMenuItem(
                          value: s.semesterId,
                          child: Text(
                            s.semesterLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedSemesterId = val;
                            // Reset dependents
                            _selectedSubjectId = null;
                          });
                        },
                        validator: (v) => v == null ? 'Semester is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading semesters'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
                const SizedBox(height: AppSpacing.sm),

                // 5. Section (Filtered by Course)
                if (_selectedCourseId != null)
                  sectionsAsync.when(
                    data: (sections) {
                      final filtered = sections.where((sec) => sec.courseId == _selectedCourseId).toList();
                      return DropdownButtonFormField<int>(
                        key: ValueKey('section_$_selectedCourseId'),
                        value: _selectedSectionId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Select Section'),
                        items: filtered.map((sec) => DropdownMenuItem(
                          value: sec.sectionId,
                          child: Text(
                            sec.sectionName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedSectionId = val;
                          });
                        },
                        validator: (v) => v == null ? 'Section is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading sections'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
                const SizedBox(height: AppSpacing.sm),

                // 6. Subject (Filtered by Course & Semester)
                if (_selectedCourseId != null && _selectedSemesterId != null)
                  subjectsAsync.when(
                    data: (subjects) {
                      final filtered = subjects.where((sub) => sub.courseId == _selectedCourseId && sub.semesterId == _selectedSemesterId).toList();
                      return DropdownButtonFormField<int>(
                        key: ValueKey('subject_${_selectedCourseId}_$_selectedSemesterId'),
                        value: _selectedSubjectId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Select Subject'),
                        items: filtered.map((sub) => DropdownMenuItem(
                          value: sub.subjectId,
                          child: Text(
                            '${sub.subjectName} (${sub.subjectCode})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedSubjectId = val;
                          });
                        },
                        validator: (v) => v == null ? 'Subject is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading subjects'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
                const SizedBox(height: AppSpacing.sm),

                // 7. Faculty (Filtered by Department)
                if (_selectedDepartmentId != null)
                  facultyAsync.when(
                    data: (facList) {
                      final filtered = facList.where((f) => f.departmentId == _selectedDepartmentId).toList();
                      return DropdownButtonFormField<int>(
                        key: ValueKey('faculty_$_selectedDepartmentId'),
                        value: _selectedFacultyId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Assign Faculty'),
                        items: filtered.map((f) => DropdownMenuItem(
                          value: f.facultyId,
                          child: Text(
                            '${f.firstName} ${f.lastName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                          ),
                        )).toList(),
                        onChanged: _isSaving ? null : (val) {
                          setState(() {
                            _selectedFacultyId = val;
                          });
                        },
                        validator: (v) => v == null ? 'Faculty assignment is required' : null,
                      );
                    },
                    error: (_, __) => const Text('Error loading faculty'),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isSaving ? null : _saveForm,
          child: _isSaving
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('Save'),
        ),
      ],
    );
  }

  void _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final payload = {
      'subjectId': _selectedSubjectId,
      'facultyId': _selectedFacultyId,
      'academicYearId': _selectedAcademicYearId,
      'sectionId': _selectedSectionId,
    };

    try {
      if (widget.allocation == null) {
        await ref.read(adminSubjectAllocationListProvider.notifier).createAllocation(payload);
      } else {
        await ref.read(adminSubjectAllocationListProvider.notifier).updateAllocation(widget.allocation!.allocationId, payload);
      }
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(widget.allocation == null ? 'Allocation created successfully.' : 'Allocation updated successfully.')),
        );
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
