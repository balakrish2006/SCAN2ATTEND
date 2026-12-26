import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_subject_provider.dart';
import '../providers/admin_semester_provider.dart';
import '../widgets/admin_subject_card.dart';

import '../widgets/admin_subject_form.dart';
import '../../data/models/admin_subject_model.dart';

class AdminSubjectManagementScreen extends ConsumerStatefulWidget {
  const AdminSubjectManagementScreen({super.key});

  @override
  ConsumerState<AdminSubjectManagementScreen> createState() => _AdminSubjectManagementScreenState();
}

class _AdminSubjectManagementScreenState extends ConsumerState<AdminSubjectManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final subjectsAsync = ref.watch(adminSubjectListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SUBJECT CONSOLE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(adminSubjectListProvider.notifier).refresh();
              ref.read(adminSemesterListProvider.notifier).refresh();
            },
          ),
        ],
      ),
      body: subjectsAsync.when(
        data: (subjects) => _buildContent(context, subjects, theme),
        error: (err, _) => _buildErrorState(err.toString()),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSubjectForm,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<AdminSubjectModel> subjects, ThemeData theme) {
    final filtered = subjects.where((s) {
      if (_searchQuery.isEmpty) return true;
      return s.subjectName.toLowerCase().contains(_searchQuery) ||
          s.subjectCode.toLowerCase().contains(_searchQuery) ||
          s.courseCode.toLowerCase().contains(_searchQuery) ||
          'semester ${s.semesterNumber}'.contains(_searchQuery);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Stats Banner
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
          child: Row(
            children: [
              Expanded(
                child: AppStatCard(
                  title: 'Total Subjects',
                  value: subjects.length.toString(),
                  icon: Icons.menu_book,
                ),
              ),
            ],
          ),
        ),

        // Search Bar Input
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by name, code, course...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => _searchController.clear(),
                    )
                  : null,
            ),
          ),
        ),

        // Subjects List
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await ref.read(adminSubjectListProvider.notifier).refresh();
              await ref.read(adminSemesterListProvider.notifier).refresh();
            },
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AdminSubjectCard(
                          subject: item,
                          onTap: () {
                            context.push(
                              RoutePaths.adminSubjectDetails.replaceAll(':id', item.subjectId.toString()),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.2),
        const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.book_outlined, size: 64, color: Colors.grey),
              SizedBox(height: AppSpacing.md),
              Text(
                'No subjects found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                'Create a subject syllabus record to get started.',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Unable to load subjects',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(adminSubjectListProvider.notifier).refresh(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _openAddSubjectForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminSubjectForm(
          onSubmit: (payload) => ref.read(adminSubjectListProvider.notifier).createSubject(payload),
        ),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Subject created successfully.')),
        );
      }
    });
  }
}
