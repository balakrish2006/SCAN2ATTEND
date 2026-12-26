import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_academic_year_provider.dart';
import '../widgets/admin_academic_year_card.dart';
import '../widgets/admin_academic_year_form.dart';
import '../../data/models/admin_academic_year_model.dart';

class AdminAcademicYearManagementScreen extends ConsumerStatefulWidget {
  const AdminAcademicYearManagementScreen({super.key});

  @override
  ConsumerState<AdminAcademicYearManagementScreen> createState() => _AdminAcademicYearManagementScreenState();
}

class _AdminAcademicYearManagementScreenState extends ConsumerState<AdminAcademicYearManagementScreen> {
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
    final academicYearsAsync = ref.watch(adminAcademicYearListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACADEMIC YEAR CONSOLE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminAcademicYearListProvider.notifier).refresh(),
          ),
        ],
      ),
      body: academicYearsAsync.when(
        data: (years) => _buildContent(context, years, theme),
        error: (err, _) => _buildErrorState(err.toString()),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddAcademicYearForm,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<AdminAcademicYearModel> years, ThemeData theme) {
    final filtered = years.where((y) {
      if (_searchQuery.isEmpty) return true;
      return y.label.toLowerCase().contains(_searchQuery) ||
          y.startYear.toString().contains(_searchQuery) ||
          y.endYear.toString().contains(_searchQuery);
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
                  title: 'Total Academic Years',
                  value: years.length.toString(),
                  icon: Icons.calendar_today_outlined,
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
              hintText: 'Search by label or year...',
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

        // Academic Years List
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.read(adminAcademicYearListProvider.notifier).refresh(),
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AdminAcademicYearCard(
                          academicYear: item,
                          onTap: () {
                            context.push(
                              RoutePaths.adminAcademicYearDetails.replaceAll(':id', item.academicYearId.toString()),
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
              Icon(Icons.calendar_today_outlined, size: 64, color: Colors.grey),
              SizedBox(height: AppSpacing.md),
              Text(
                'No academic years found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                'Create an academic year to get started.',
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
              'Unable to load academic years',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(adminAcademicYearListProvider.notifier).refresh(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _openAddAcademicYearForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminAcademicYearForm(
          onSubmit: (payload) => ref.read(adminAcademicYearListProvider.notifier).createAcademicYear(payload),
        ),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Academic Year created successfully.')),
        );
      }
    });
  }
}
