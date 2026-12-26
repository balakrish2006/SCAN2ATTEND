import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';

class StudentDashboardPlaceholder extends ConsumerWidget {
  const StudentDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);

    String name = 'Student';
    String email = '';

    authState.maybeWhen(
      authenticated: (_, __, user) {
        name = '${user.firstName} ${user.lastName}';
        email = user.email;
      },
      orElse: () {},
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome, $name',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                email,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    'Student Dashboard Content (Placeholder)',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppButton(
                text: 'Sign Out',
                onPressed: () {
                  ref.read(authNotifierProvider.notifier).logout();
                },
                style: AppButtonStyle.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
