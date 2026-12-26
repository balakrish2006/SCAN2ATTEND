import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';

part 'local_notification_storage.g.dart';

class LocalNotificationStorage {
  final FlutterSecureStorage _storage;

  LocalNotificationStorage(this._storage);

  String _getStorageKey(int userId) => 'notifications_read_$userId';

  Future<Set<String>> getReadKeys(int userId) async {
    try {
      final key = _getStorageKey(userId);
      final jsonStr = await _storage.read(key: key);
      if (jsonStr == null || jsonStr.isEmpty) {
        return {};
      }
      final list = jsonDecode(jsonStr) as List<dynamic>;
      return list.map((item) => item.toString()).toSet();
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadKeys(int userId, Set<String> keys) async {
    try {
      final key = _getStorageKey(userId);
      final jsonStr = jsonEncode(keys.toList());
      await _storage.write(key: key, value: jsonStr);
    } catch (_) {
      // Fail silently to prevent app crashes
    }
  }

  Future<void> markAsRead(int userId, String notificationKey) async {
    final keys = await getReadKeys(userId);
    keys.add(notificationKey);
    await saveReadKeys(userId, keys);
  }

  Future<void> markAllAsRead(int userId, List<String> notificationKeys) async {
    final keys = await getReadKeys(userId);
    keys.addAll(notificationKeys);
    await saveReadKeys(userId, keys);
  }
}

@riverpod
LocalNotificationStorage localNotificationStorage(LocalNotificationStorageRef ref) {
  final secureStorage = ref.watch(secureStorageInstanceProvider);
  return LocalNotificationStorage(secureStorage);
}
