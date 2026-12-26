import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dio/dio.dart';
import '../../../../app/providers/global_providers.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/feedback/app_badge.dart';
import '../providers/faculty_session_provider.dart';
import '../../data/models/attendance_session_model.dart';
import '../../data/repositories/faculty_repository_impl.dart';

class FacultyActiveSessionScreen extends ConsumerStatefulWidget {
  const FacultyActiveSessionScreen({super.key});

  @override
  ConsumerState<FacultyActiveSessionScreen> createState() => _FacultyActiveSessionScreenState();
}

class _FacultyActiveSessionScreenState extends ConsumerState<FacultyActiveSessionScreen> {
  AttendanceSessionModel? _session;
  bool _isLoading = false;
  String? _error;
  Uint8List? _qrBytes;
  bool _loadingQr = false;

  Timer? _countdownTimer;
  Timer? _pollingTimer;

  String _countdownText = '--:--';
  int _presentCount = 0;
  int _totalCount = 0;
  bool _isExpired = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initSession();
    });
  }

  @override
  void dispose() {
    _stopTimers();
    super.dispose();
  }

  void _stopTimers() {
    _countdownTimer?.cancel();
    _pollingTimer?.cancel();
  }

  void _initSession() {
    final sessionState = ref.read(facultySessionProvider);
    sessionState.maybeWhen(
      success: (session) {
        setState(() {
          _session = session;
        });
        _loadQrBytes(session.sessionId);
        _startTimers(session);
      },
      orElse: () {
        _fetchActiveSession();
      },
    );
  }

  Future<void> _fetchActiveSession() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final repository = ref.read(facultyRepositoryProvider);
      final session = await repository.getActiveSession();
      setState(() {
        _session = session;
        _isLoading = false;
      });
      await _loadQrBytes(session.sessionId);
      _startTimers(session);
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '').replaceFirst('ValidationException: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _loadQrBytes(int sessionId) async {
    setState(() {
      _loadingQr = true;
    });
    try {
      final dio = ref.read(dioProvider);
      final response = await dio.get(
        '/api/attendance-sessions/$sessionId/qr',
        options: Options(responseType: ResponseType.bytes),
      );
      if (mounted) {
        setState(() {
          _qrBytes = Uint8List.fromList(response.data as List<int>);
          _loadingQr = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadingQr = false;
        });
      }
    }
  }

  void _startTimers(AttendanceSessionModel session) {
    _stopTimers();

    final expiryTime = DateTime.parse(session.expiryTime);
    _updateCountdown(expiryTime);

    // 1-second countdown ticker
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateCountdown(expiryTime);
    });

    // Initial check-in count load
    _fetchAttendanceCount(session.sessionId);

    // 5-second polling loop for attendance counts
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!_isExpired) {
        _fetchAttendanceCount(session.sessionId);
      }
    });
  }

  void _updateCountdown(DateTime expiryTime) {
    final now = DateTime.now();
    final difference = expiryTime.difference(now);

    if (difference.isNegative) {
      setState(() {
        _countdownText = 'Expired';
        _isExpired = true;
      });
      _stopTimers();
      return;
    }

    final minutes = difference.inMinutes;
    final seconds = difference.inSeconds % 60;
    setState(() {
      _countdownText = "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
    });
  }

  Future<void> _fetchAttendanceCount(int sessionId) async {
    try {
      final repository = ref.read(facultyRepositoryProvider);
      final counts = await repository.getAttendanceCount(sessionId);
      if (mounted) {
        setState(() {
          _presentCount = counts['present'] as int? ?? 0;
          _totalCount = counts['total'] as int? ?? 0;
        });
      }
    } catch (_) {
      // Fail silently to prevent interrupting countdown ticks
    }
  }

  Future<void> _closeSession() async {
    if (_session == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Close Session'),
        content: const Text('Are you sure you want to end this attendance session? Students will no longer be able to scan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Close'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      _stopTimers();
      setState(() {
        _isLoading = true;
      });
      try {
        await ref.read(facultySessionProvider.notifier).closeSession(_session!.sessionId);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Attendance session ended successfully.')),
          );
          context.pop();
        }
      } catch (e) {
        setState(() {
          _isLoading = false;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to close session: $e'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Session'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? _buildErrorScreen()
              : _session == null
                  ? _buildEmptyScreen()
                  : _buildActiveSessionView(isDark),
    );
  }

  Widget _buildActiveSessionView(bool isDark) {
    final double pct = _totalCount > 0 ? (_presentCount / _totalCount) * 100 : 0.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Card
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  Text(
                    _session!.subjectName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _session!.subjectCode,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppBadge(
                        type: _isExpired ? AppStatusType.absent : AppStatusType.present,
                        customLabel: _isExpired ? 'CLOSED' : 'OPEN',
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Text(
                        _countdownText,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: _isExpired ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // QR Code Card
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  Text(
                    'Take Attendance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  const Text(
                    'Ask students to scan the QR code to check in.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: _loadingQr
                        ? const Center(child: CircularProgressIndicator())
                        : _qrBytes != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.memory(_qrBytes!),
                              )
                            : const Center(
                                child: Icon(
                                  Icons.qr_code_2_rounded,
                                  size: 100,
                                  color: Colors.grey,
                                ),
                              ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Live Metrics Counters
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMetric('$_presentCount / $_totalCount', 'Students Attended'),
                  _buildMetric('${pct.toStringAsFixed(1)}%', 'Attendance Rate'),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Close button
          SizedBox(
            width: double.infinity,
            child: AppButton(
              text: 'End Session',
              onPressed: _closeSession,
              style: AppButtonStyle.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
      ],
    );
  }

  Widget _buildErrorScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error, size: 48),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'No Active Session Detected',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.outline),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: _fetchActiveSession,
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline, color: Colors.grey, size: 48),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'No Active Session',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'You do not have any active attendance session running at this moment.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Start New Session',
              onPressed: () {
                context.pushReplacement(RoutePaths.facultyCreateSession);
              },
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
