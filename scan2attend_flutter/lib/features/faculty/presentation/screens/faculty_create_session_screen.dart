import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../providers/faculty_session_provider.dart';
import '../../data/models/subject_allocation_model.dart';

class FacultyCreateSessionScreen extends ConsumerStatefulWidget {
  const FacultyCreateSessionScreen({super.key});

  @override
  ConsumerState<FacultyCreateSessionScreen> createState() => _FacultyCreateSessionScreenState();
}

class _FacultyCreateSessionScreenState extends ConsumerState<FacultyCreateSessionScreen> {
  SubjectAllocationModel? _selectedAllocation;
  int _selectedDuration = 10; // Default to 10 minutes

  final List<int> _durations = [5, 10, 15, 30];

  @override
  Widget build(BuildContext context) {
    final allocationsAsync = ref.watch(activeAllocationsProvider);
    final sessionState = ref.watch(facultySessionProvider);

    // Listen for creation status transitions
    ref.listen(facultySessionProvider, (previous, next) {
      next.maybeWhen(
        success: (session) {
          // Navigate to the active session viewer screen
          context.pushReplacement(RoutePaths.facultyActiveSession);
        },
        failure: (errMsg) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errMsg),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        },
        orElse: () {},
      );
    });

    final isSubmitting = sessionState.maybeWhen(
      creating: () => true,
      orElse: () => false,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Start Attendance'),
      ),
      body: Stack(
        children: [
          allocationsAsync.when(
            data: (allocations) => _buildFormContent(allocations, isSubmitting),
            error: (err, _) => _buildErrorState(err.toString()),
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
          ),
          if (isSubmitting)
            Container(
              color: Colors.black.withValues(alpha: 0.3),
              child: const Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: AppSpacing.md),
                        Text('Generating QR Code...'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFormContent(List<SubjectAllocationModel> allocations, bool isSubmitting) {
    if (allocations.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
                size: 48,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'No Active Allocations Found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'You do not have any active subject allocations assigned. Please check with the administrator.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                text: 'Go Back',
                onPressed: () => context.pop(),
                style: AppButtonStyle.primary,
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Create Session',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Select a class allocation and choose a duration to generate a temporary attendance QR code.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Allocation Dropdown Card
          const Text(
            'Class Allocation',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: AppSpacing.xs),
          AppCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 4),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<SubjectAllocationModel>(
                  isExpanded: true,
                  hint: const Text('Select Class Subject'),
                  value: _selectedAllocation,
                  items: allocations.map((alloc) {
                    return DropdownMenuItem<SubjectAllocationModel>(
                      value: alloc,
                      child: Text(
                        '${alloc.subjectName} (${alloc.sectionName} - ${alloc.academicYearLabel})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: isSubmitting
                      ? null
                      : (val) {
                          setState(() {
                            _selectedAllocation = val;
                          });
                        },
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Duration Presets Card
          const Text(
            'Session Duration',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _durations.map((duration) {
              final isSelected = _selectedDuration == duration;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: InkWell(
                    onTap: isSubmitting
                        ? null
                        : () {
                            setState(() {
                              _selectedDuration = duration;
                            });
                          },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          '$duration Min',
                          style: TextStyle(
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected
                                ? Theme.of(context).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Generate Button
          SizedBox(
            width: double.infinity,
            child: AppButton(
              text: 'Generate QR Code',
              onPressed: _selectedAllocation == null || isSubmitting
                  ? null
                  : () {
                      ref.read(facultySessionProvider.notifier).createSession(
                            _selectedAllocation!.allocationId,
                            _selectedDuration,
                          );
                    },
              style: AppButtonStyle.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Failed to load allocations',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.refresh(activeAllocationsProvider),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
