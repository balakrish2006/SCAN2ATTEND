import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../data/sources/local_notification_storage.dart';
import '../../data/repositories/notifications_repository_impl.dart';

part 'notification_provider.g.dart';

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String type; // INFO, WARNING, SUCCESS, ALERT
  final String timestamp;
  final bool isRead;
  final String uniqueKey;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    required this.isRead,
    required this.uniqueKey,
  });

  AppNotification copyWith({
    String? id,
    String? title,
    String? message,
    String? type,
    String? timestamp,
    bool? isRead,
    String? uniqueKey,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      uniqueKey: uniqueKey ?? this.uniqueKey,
    );
  }
}

@riverpod
class Notification extends _$Notification {
  @override
  Future<List<AppNotification>> build() async {
    final authState = ref.watch(authNotifierProvider);

    return authState.maybeWhen(
      authenticated: (token, role, user) async {
        final storage = ref.read(localNotificationStorageProvider);
        final repository = ref.read(notificationsRepositoryProvider);
        
        final readKeys = await storage.getReadKeys(user.userId);

        if (role == 'STUDENT') {
          final list = await repository.getStudentNotifications();
          return list.map((item) {
            final key = 'student_${item.type}_${item.title}_${item.message}';
            final isRead = readKeys.contains(key) || item.isRead;
            return AppNotification(
              id: item.id,
              title: item.title,
              message: item.message,
              type: item.type,
              timestamp: item.createdAt,
              isRead: isRead,
              uniqueKey: key,
            );
          }).toList();
        } else if (role == 'FACULTY') {
          final list = await repository.getFacultyNotifications();
          return list.map((item) {
            final key = 'faculty_${item.type}_${item.message}';
            final isRead = readKeys.contains(key);
            return AppNotification(
              id: item.id,
              title: 'Faculty Notice',
              message: item.message,
              type: item.type,
              timestamp: item.timestamp,
              isRead: isRead,
              uniqueKey: key,
            );
          }).toList();
        } else if (role == 'ADMIN') {
          final list = await repository.getAdminNotifications();
          return list.map((item) {
            final key = 'admin_${item.type}_${item.title}_${item.message}';
            final isRead = readKeys.contains(key) || item.isRead;
            return AppNotification(
              id: item.id,
              title: item.title,
              message: item.message,
              type: item.type,
              timestamp: item.createdAt,
              isRead: isRead,
              uniqueKey: key,
            );
          }).toList();
        }
        return const [];
      },
      orElse: () => const [],
    );
  }

  Future<void> markAsRead(String uniqueKey) async {
    final authState = ref.read(authNotifierProvider);
    final storage = ref.read(localNotificationStorageProvider);

    await authState.maybeWhen(
      authenticated: (token, role, user) async {
        await storage.markAsRead(user.userId, uniqueKey);
        
        final currentList = state.value;
        if (currentList != null) {
          state = AsyncValue.data(
            currentList.map((n) => n.uniqueKey == uniqueKey ? n.copyWith(isRead: true) : n).toList(),
          );
        }
      },
      orElse: () {},
    );
  }

  Future<void> markAllAsRead() async {
    final authState = ref.read(authNotifierProvider);
    final storage = ref.read(localNotificationStorageProvider);

    await authState.maybeWhen(
      authenticated: (token, role, user) async {
        final currentList = state.value;
        if (currentList == null || currentList.isEmpty) return;

        final keys = currentList.map((n) => n.uniqueKey).toList();
        await storage.markAllAsRead(user.userId, keys);

        state = AsyncValue.data(
          currentList.map((n) => n.copyWith(isRead: true)).toList(),
        );
      },
      orElse: () {},
    );
  }

  Future<void> refreshNotifications() async {
    state = const AsyncValue.loading();
    ref.invalidateSelf();
    await future;
  }
}

@riverpod
int unreadNotificationsCount(UnreadNotificationsCountRef ref) {
  final listAsync = ref.watch(notificationProvider);
  return listAsync.maybeWhen(
    data: (list) => list.where((n) => !n.isRead).length,
    orElse: () => 0,
  );
}
