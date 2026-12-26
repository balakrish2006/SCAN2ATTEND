import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/qr_scanner_provider.dart';
import '../providers/student_dashboard_provider.dart';

class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  ConsumerState<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _controller;
  bool _hasProcessed = false;
  bool _isRetrying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    switch (state) {
      case AppLifecycleState.resumed:
        final scannerState = ref.read(qRScannerProvider);
        scannerState.maybeWhen(
          idle: () {
            if (!_controller.value.isRunning) {
              _controller.start();
            }
          },
          scanning: () {
            if (!_controller.value.isRunning) {
              _controller.start();
            }
          },
          orElse: () {},
        );
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (_controller.value.isRunning) {
          _controller.stop();
        }
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  Future<void> _handleRetry() async {
    if (_isRetrying || !mounted) return;
    setState(() {
      _isRetrying = true;
      _hasProcessed = false;
    });

    try {
      ref.read(qRScannerProvider.notifier).reset();
      if (!_controller.value.isRunning) {
        await _controller.start();
      }
    } catch (e) {
      debugPrint('Error restarting camera on retry: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isRetrying = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scannerState = ref.watch(qRScannerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Trigger actions based on scanner state changes without side-effects in build
    ref.listen(qRScannerProvider, (previous, next) {
      next.maybeWhen(
        submitting: () {
          if (_controller.value.isRunning) {
            _controller.stop();
          }
        },
        success: (response) {
          // Trigger pull to refresh in background to fetch updated dashboard stats
          ref.read(studentDashboardProvider.notifier).refresh();
          // Stop camera detection
          if (_controller.value.isRunning) {
            _controller.stop();
          }
          // Pop screen after 2 seconds
          final router = GoRouter.of(context);
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              router.pop();
            }
          });
        },
        failure: (_) {
          if (_controller.value.isRunning) {
            _controller.stop();
          }
        },
        orElse: () {},
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Code'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          // 1. Mobile Scanner Camera Viewport
          scannerState.maybeWhen(
            success: (_) => Container(color: Colors.black),
            orElse: () => MobileScanner(
              controller: _controller,
              errorBuilder: (context, error, child) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white70,
                          size: 48,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          error.errorDetails?.message ?? error.errorCode.message,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        OutlinedButton.icon(
                          onPressed: () async {
                            try {
                              await _controller.start();
                            } catch (_) {}
                          },
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          label: const Text(
                            'Retry Camera',
                            style: TextStyle(color: Colors.white),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white54),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              onDetect: (capture) {
                if (_hasProcessed) return;

                final barcodes = capture.barcodes;
                for (final barcode in barcodes) {
                  final token = barcode.rawValue;
                  if (token != null && token.isNotEmpty) {
                    _hasProcessed = true;
                    ref.read(qRScannerProvider.notifier).submitQRToken(token);
                    break;
                  }
                }
              },
            ),
          ),

          // 2. Translucent Cut-Out Overlay (Scanner Target Frame)
          scannerState.maybeWhen(
            success: (_) => const SizedBox.shrink(),
            submitting: () => const SizedBox.shrink(),
            orElse: () => _buildTargetOverlay(context),
          ),

          // 3. UI State Overlays
          scannerState.when(
            idle: () {
              return const SizedBox.shrink();
            },
            scanning: () {
              return const SizedBox.shrink();
            },
            submitting: () => _buildSubmittingOverlay(context, isDark),
            success: (response) => _buildSuccessOverlay(context, response, isDark),
            failure: (errorMsg) {
              return _buildFailureOverlay(context, errorMsg, isDark);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTargetOverlay(BuildContext context) {
    return Stack(
      children: [
        // Scanner frame
        Center(
          child: Container(
            width: 256,
            height: 256,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.primaryDark,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),

        // Instruction text
        Positioned(
          bottom: 60,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Align the QR code within the frame',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmittingOverlay(BuildContext context, bool isDark) {
    return Container(
      color: Colors.black.withValues(alpha: 0.75),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppColors.primaryDark),
            SizedBox(height: AppSpacing.lg),
            Text(
              'Verifying check-in...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessOverlay(
    BuildContext context,
    dynamic response,
    bool isDark,
  ) {
    final bg = isDark ? AppColors.presentBgDark : AppColors.presentBgLight;
    final text = isDark ? AppColors.presentTextDark : AppColors.presentTextLight;

    return Container(
      color: isDark ? AppColors.bgDark : AppColors.bgLight,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: bg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: text,
                  size: 80,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Checked In Successfully!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: text,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                response.subjectName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Faculty: ${response.facultyName}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFailureOverlay(BuildContext context, String errorMsg, bool isDark) {
    return Container(
      color: Colors.black.withValues(alpha: 0.85),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(AppSpacing.xl),
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.redAccent,
                  size: 60,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Check-In Failed',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  errorMsg,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          ref.read(qRScannerProvider.notifier).reset();
                          context.pop();
                        },
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppButton(
                        text: 'Retry',
                        isLoading: _isRetrying,
                        onPressed: _isRetrying ? null : _handleRetry,
                        style: AppButtonStyle.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
