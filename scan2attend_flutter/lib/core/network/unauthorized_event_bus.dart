import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'unauthorized_event_bus.g.dart';

class UnauthorizedEventBus {
  final _controller = StreamController<String>.broadcast();

  Stream<String> get stream => _controller.stream;

  void notify(String reason) {
    _controller.add(reason);
  }
}

@riverpod
UnauthorizedEventBus unauthorizedEventBus(UnauthorizedEventBusRef ref) {
  return UnauthorizedEventBus();
}
