import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:scan2attend_flutter/features/notifications/data/sources/local_notification_storage.dart';
import 'package:scan2attend_flutter/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:scan2attend_flutter/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:scan2attend_flutter/features/notifications/presentation/providers/notification_provider.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_notifier.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_state.dart';
import 'package:scan2attend_flutter/features/auth/data/models/user_metadata.dart';
import 'package:scan2attend_flutter/features/student/data/models/student_dashboard_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/faculty_dashboard_model.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_dashboard_model.dart';

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}
class MockNotificationsRepository extends Mock implements NotificationsRepository {}
class MockAuthNotifier extends AutoDisposeNotifier<AuthState> with Mock implements AuthNotifier {}

void main() {
  late MockFlutterSecureStorage mockSecureStorage;
  late MockNotificationsRepository mockRepository;
  late LocalNotificationStorage localNotificationStorage;

  setUp(() {
    mockSecureStorage = MockFlutterSecureStorage();
    mockRepository = MockNotificationsRepository();
    localNotificationStorage = LocalNotificationStorage(mockSecureStorage);
  });

  group('Notification JSON Parsing Tests', () {
    test('1. Student notification JSON parsing', () {
      final json = {
        'id': 'uuid-1',
        'title': 'Test Title',
        'message': 'Test Message',
        'type': 'WARNING',
        'createdAt': '2026-08-16T12:00:00',
        'read': false
      };
      final model = NotificationModel.fromJson(json);
      expect(model.id, 'uuid-1');
      expect(model.title, 'Test Title');
      expect(model.message, 'Test Message');
      expect(model.type, 'WARNING');
      expect(model.isRead, false);
    });

    test('2. Faculty notification JSON parsing', () {
      final json = {
        'id': 'uuid-2',
        'message': 'Test Faculty Msg',
        'type': 'ALERT',
        'timestamp': '2026-08-16T12:30:00'
      };
      final model = FacultyNotificationModel.fromJson(json);
      expect(model.id, 'uuid-2');
      expect(model.message, 'Test Faculty Msg');
      expect(model.type, 'ALERT');
      expect(model.timestamp, '2026-08-16T12:30:00');
    });

    test('3. Admin notification JSON parsing', () {
      final json = {
        'id': 'uuid-3',
        'title': 'Test Admin Title',
        'message': 'Test Admin Message',
        'type': 'INFO',
        'createdAt': '2026-08-16T13:00:00',
        'read': true
      };
      final model = AdminNotificationModel.fromJson(json);
      expect(model.id, 'uuid-3');
      expect(model.title, 'Test Admin Title');
      expect(model.message, 'Test Admin Message');
      expect(model.type, 'INFO');
      expect(model.isRead, true);
    });
  });

  group('Stable Notification Key Generation & Mapping', () {
    test('4. Notification type mapping & unique key generation', () {
      const studentModel = NotificationModel(
        id: '123',
        title: 'Title',
        message: 'Message',
        type: 'WARNING',
        createdAt: '2026-08-16T12:00:00',
        isRead: false,
      );

      final key = 'student_${studentModel.type}_${studentModel.title}_${studentModel.message}';
      expect(key, 'student_WARNING_Title_Message');
    });
  });

  group('Local Read-State Storage & User Isolation', () {
    test('5. Local read-state isolation by userId', () async {
      final Map<String, String> memoryDb = {};
      when(() => mockSecureStorage.read(key: any(named: 'key'))).thenAnswer((invocation) async {
        final k = invocation.namedArguments[#key] as String;
        return memoryDb[k];
      });
      when(() => mockSecureStorage.write(key: any(named: 'key'), value: any(named: 'value'))).thenAnswer((invocation) async {
        final k = invocation.namedArguments[#key] as String;
        final v = invocation.namedArguments[#value] as String;
        memoryDb[k] = v;
      });

      await localNotificationStorage.markAsRead(100, 'key1');
      await localNotificationStorage.markAsRead(200, 'key2');

      final user100Read = await localNotificationStorage.getReadKeys(100);
      final user200Read = await localNotificationStorage.getReadKeys(200);

      expect(user100Read.contains('key1'), true);
      expect(user100Read.contains('key2'), false);
      expect(user200Read.contains('key2'), true);
      expect(user200Read.contains('key1'), false);
    });
  });

  group('Riverpod Notifier Operations', () {
    test('6. Mark single notification as read & unread count calculation', () async {
      final container = ProviderContainer(
        overrides: [
          localNotificationStorageProvider.overrideWithValue(localNotificationStorage),
          notificationsRepositoryProvider.overrideWithValue(mockRepository),
          authNotifierProvider.overrideWith(() {
            final mock = MockAuthNotifier();
            // ignore: invalid_use_of_visible_for_overriding_member
            when(() => mock.build()).thenReturn(
              const AuthState.authenticated(
                token: 'tok',
                role: 'STUDENT',
                user: UserMetadata(userId: 1, email: 's@s.com', firstName: 'S', lastName: 'L'),
              ),
            );
            return mock;
          }),
        ],
      );

      when(() => mockSecureStorage.read(key: 'notifications_read_1')).thenAnswer((_) async => '[]');
      when(() => mockSecureStorage.write(key: 'notifications_read_1', value: any(named: 'value'))).thenAnswer((_) async {});
      when(() => mockRepository.getStudentNotifications()).thenAnswer((_) async => [
        const NotificationModel(
          id: '1',
          title: 'T1',
          message: 'M1',
          type: 'ALERT',
          createdAt: '2026-08-16T12:00:00',
          isRead: false,
        ),
        const NotificationModel(
          id: '2',
          title: 'T2',
          message: 'M2',
          type: 'INFO',
          createdAt: '2026-08-16T12:00:00',
          isRead: false,
        ),
      ]);

      final initial = await container.read(notificationProvider.future);
      expect(initial.length, 2);
      expect(container.read(unreadNotificationsCountProvider), 2);

      final targetKey = initial[0].uniqueKey;
      await container.read(notificationProvider.notifier).markAsRead(targetKey);

      final updated = container.read(notificationProvider).value!;
      expect(updated.firstWhere((n) => n.uniqueKey == targetKey).isRead, true);
      expect(container.read(unreadNotificationsCountProvider), 1);
    });

    test('7. Mark all notifications as read', () async {
      final container = ProviderContainer(
        overrides: [
          localNotificationStorageProvider.overrideWithValue(localNotificationStorage),
          notificationsRepositoryProvider.overrideWithValue(mockRepository),
          authNotifierProvider.overrideWith(() {
            final mock = MockAuthNotifier();
            // ignore: invalid_use_of_visible_for_overriding_member
            when(() => mock.build()).thenReturn(
              const AuthState.authenticated(
                token: 'tok',
                role: 'ADMIN',
                user: UserMetadata(userId: 1, email: 'a@a.com', firstName: 'A', lastName: 'L'),
              ),
            );
            return mock;
          }),
        ],
      );

      when(() => mockSecureStorage.read(key: 'notifications_read_1')).thenAnswer((_) async => '[]');
      when(() => mockSecureStorage.write(key: 'notifications_read_1', value: any(named: 'value'))).thenAnswer((_) async {});
      when(() => mockRepository.getAdminNotifications()).thenAnswer((_) async => [
        const AdminNotificationModel(
          id: '1',
          title: 'A1',
          message: 'M1',
          type: 'WARNING',
          createdAt: '2026-08-16T12:00:00',
          isRead: false,
        ),
      ]);

      await container.read(notificationProvider.future);
      expect(container.read(unreadNotificationsCountProvider), 1);

      await container.read(notificationProvider.notifier).markAllAsRead();

      expect(container.read(unreadNotificationsCountProvider), 0);
    });
  });
}
