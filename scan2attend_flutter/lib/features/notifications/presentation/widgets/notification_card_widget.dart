import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../providers/notification_provider.dart';

class NotificationCardWidget extends ConsumerWidget {
  final AppNotification notification;

  const NotificationCardWidget({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isRead = notification.isRead;

    // Semantic indicators
    Color accentColor;
    IconData icon;

    switch (notification.type.toUpperCase()) {
      case 'ALERT':
        accentColor = Colors.red;
        icon = Icons.error_outline_rounded;
        break;
      case 'WARNING':
        accentColor = Colors.orange;
        icon = Icons.warning_amber_rounded;
        break;
      case 'SUCCESS':
        accentColor = Colors.green;
        icon = Icons.check_circle_outline_rounded;
        break;
      case 'INFO':
      default:
        accentColor = theme.colorScheme.primary;
        icon = Icons.info_outline_rounded;
        break;
    }

    String formattedDate = '';
    try {
      final parsed = DateTime.parse(notification.timestamp);
      formattedDate = DateFormat('MMM d, h:mm a').format(parsed);
    } catch (_) {
      formattedDate = notification.timestamp;
    }

    return Opacity(
      opacity: isRead ? 0.6 : 1.0,
      child: Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        elevation: isRead ? 0 : 1,
        color: isRead ? theme.colorScheme.surfaceVariant.withOpacity(0.3) : theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isRead
                ? theme.colorScheme.outlineVariant.withOpacity(0.2)
                : theme.colorScheme.outlineVariant,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            ref.read(notificationProvider.notifier).markAsRead(notification.uniqueKey);
            _handleDeepLink(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: accentColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              notification.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                                color: theme.colorScheme.onSurface,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          if (formattedDate.isNotEmpty) ...[
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              formattedDate,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification.message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 12,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleDeepLink(BuildContext context) {
    final title = notification.title.toLowerCase();
    final message = notification.message.toLowerCase();

    if (title.contains('check-in') || message.contains('check-in') || message.contains('active qr')) {
      context.push(RoutePaths.studentScan);
    } else if (title.contains('session active') || message.contains('session active') || message.contains('attendance is running')) {
      context.push(RoutePaths.facultyActiveSession);
    }
  }
}
