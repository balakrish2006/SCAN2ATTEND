import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';

void main() {
  debugPrint('=== Flutter MAIN Starting ===');
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('=== WidgetsFlutterBinding Initialized ===');
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
  debugPrint('=== runApp Called ===');
}
