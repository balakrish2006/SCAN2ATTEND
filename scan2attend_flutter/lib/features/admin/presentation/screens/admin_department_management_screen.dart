import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_department_provider.dart';
import '../widgets/admin_department_card.dart';
import '../widgets/admin_department_form.dart';
import '../../data/models/admin_department_model.dart';

class AdminDepartmentManagementScreen extends ConsumerStatefulWidget {
  const AdminDepartmentManagementScreen({super.key});

  @override
  ConsumerState<AdminDepartmentManagementScreen> createState() => _AdminDepartmentManagementScreenState();
}

class _AdminDepartmentManagementScreenState extends ConsumerState<AdminDepartmentManagementScreen> {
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
    final departmentsAsync = ref.watch(adminDepartmentListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('DEPARTMENT CONSOLE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminDepartmentListProvider.notifier).refresh(),
          ),
        ],
      ),
      body: departmentsAsync.when(
        data: (departments) => _buildContent(context, departments, theme),
        error: (err, _) => _buildErrorState(err.toString()),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddDepartmentForm,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<AdminDepartmentModel> departments, ThemeData theme) {
    // 1. Dynamic search filtering
    final filtered = departments.where((d) {
      if (_searchQuery.isEmpty) return true;
      return d.departmentName.toLowerCase().contains(_searchQuery) ||
          d.departmentCode.toLowerCase().contains(_searchQuery);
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
                  title: 'Total Departments',
                  value: departments.length.toString(),
                  icon: Icons.corporate_fare_outlined,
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
              hintText: 'Search by name, code...',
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

        // Departments List
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.read(adminDepartmentListProvider.notifier).refresh(),
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AdminDepartmentCard(
                          department: item,
                          onTap: () {
                            context.push(
                              RoutePaths.adminDepartmentDetails.replaceAll(':id', item.departmentId.toString()),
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
              Icon(Icons.corporate_fare_outlined, size: 64, color: Colors.grey),
              SizedBox(height: AppSpacing.md),
              Text(
                'No departments found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                'Create a department to get started.',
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
              'Unable to load departments',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(adminDepartmentListProvider.notifier).refresh(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _openAddDepartmentForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminDepartmentForm(
          onSubmit: (payload) => ref.read(adminDepartmentListProvider.notifier).createDepartment(payload),
        ),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Department created successfully.')),
        );
      }
    });
  }
}
