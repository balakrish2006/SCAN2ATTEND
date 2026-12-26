import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_semester_provider.dart';
import '../widgets/admin_semester_card.dart';
import '../widgets/admin_semester_form.dart';
import '../../data/models/admin_semester_model.dart';

class AdminSemesterManagementScreen extends ConsumerStatefulWidget {
  const AdminSemesterManagementScreen({super.key});

  @override
  ConsumerState<AdminSemesterManagementScreen> createState() => _AdminSemesterManagementScreenState();
}

class _AdminSemesterManagementScreenState extends ConsumerState<AdminSemesterManagementScreen> {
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
    final semestersAsync = ref.watch(adminSemesterListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SEMESTER CONSOLE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminSemesterListProvider.notifier).refresh(),
          ),
        ],
      ),
      body: semestersAsync.when(
        data: (semesters) => _buildContent(context, semesters, theme),
        error: (err, _) => _buildErrorState(err.toString()),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSemesterForm,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<AdminSemesterModel> semesters, ThemeData theme) {
    final filtered = semesters.where((s) {
      if (_searchQuery.isEmpty) return true;
      return s.semesterLabel.toLowerCase().contains(_searchQuery) ||
          s.semesterNumber.toString().contains(_searchQuery);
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
                  title: 'Total Semesters',
                  value: semesters.length.toString(),
                  icon: Icons.calendar_view_day_outlined,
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
              hintText: 'Search by label or number...',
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

        // Semesters List
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.read(adminSemesterListProvider.notifier).refresh(),
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AdminSemesterCard(
                          semester: item,
                          onTap: () {
                            context.push(
                              RoutePaths.adminSemesterDetails.replaceAll(':id', item.semesterId.toString()),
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
              Icon(Icons.calendar_view_day_outlined, size: 64, color: Colors.grey),
              SizedBox(height: AppSpacing.md),
              Text(
                'No semesters found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                'Create a semester to get started.',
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
              'Unable to load semesters',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(adminSemesterListProvider.notifier).refresh(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _openAddSemesterForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminSemesterForm(
          onSubmit: (payload) => ref.read(adminSemesterListProvider.notifier).createSemester(payload),
        ),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Semester created successfully.')),
        );
      }
    });
  }
}
