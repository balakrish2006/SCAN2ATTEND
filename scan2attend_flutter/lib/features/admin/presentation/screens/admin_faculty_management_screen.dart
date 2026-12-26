import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_stat_card.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_faculty_provider.dart';
import '../widgets/admin_faculty_card.dart';
import '../widgets/admin_faculty_form.dart';
import '../../data/models/admin_faculty_model.dart';

class AdminFacultyManagementScreen extends ConsumerStatefulWidget {
  const AdminFacultyManagementScreen({super.key});

  @override
  ConsumerState<AdminFacultyManagementScreen> createState() => _AdminFacultyManagementScreenState();
}

class _AdminFacultyManagementScreenState extends ConsumerState<AdminFacultyManagementScreen> {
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
    final facultyAsync = ref.watch(adminFacultyListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FACULTY CONSOLE'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminFacultyListProvider.notifier).refresh(),
          ),
        ],
      ),
      body: facultyAsync.when(
        data: (faculty) => _buildContent(context, faculty, theme),
        error: (err, _) => _buildErrorState(err.toString()),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddFacultyForm,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<AdminFacultyModel> faculty, ThemeData theme) {
    // 1. Dynamic search filtering
    final filtered = faculty.where((f) {
      if (_searchQuery.isEmpty) return true;
      final fullName = '${f.firstName} ${f.lastName}'.toLowerCase();
      return fullName.contains(_searchQuery) ||
          f.employeeId.toLowerCase().contains(_searchQuery) ||
          f.departmentCode.toLowerCase().contains(_searchQuery) ||
          f.email.toLowerCase().contains(_searchQuery) ||
          (f.designation?.toLowerCase().contains(_searchQuery) ?? false);
    }).toList();

    // Dynamically calculate departments represented
    final departmentsRepresented = faculty.map((f) => f.departmentCode).toSet();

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
                  title: 'Total Faculty',
                  value: faculty.length.toString(),
                  icon: Icons.badge_outlined,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppStatCard(
                  title: 'Departments',
                  value: departmentsRepresented.length.toString(),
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
              hintText: 'Search by name, employee ID, email, department...',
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

        // Faculty List
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.read(adminFacultyListProvider.notifier).refresh(),
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AdminFacultyCard(
                          faculty: item,
                          onTap: () {
                            context.push(
                              RoutePaths.adminFacultyDetails.replaceAll(':id', item.facultyId.toString()),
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
              Icon(Icons.people_outline, size: 64, color: Colors.grey),
              SizedBox(height: AppSpacing.md),
              Text(
                'No faculty members found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                'Try adjusting your search criteria or register a faculty member.',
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
              'Unable to load faculty',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(adminFacultyListProvider.notifier).refresh(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _openAddFacultyForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminFacultyForm(
          onSubmit: (payload) => ref.read(adminFacultyListProvider.notifier).addFaculty(payload),
        ),
      ),
    ).then((result) {
      if (result == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Faculty registered successfully.')),
        );
      }
    });
  }
}
