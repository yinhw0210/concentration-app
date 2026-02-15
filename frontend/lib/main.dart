import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'src/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initializeIsar();

  runApp(const ProviderScope(child: TimeFixerApp()));
}

Future<void> _initializeIsar() async {
  final appDirectory = await getApplicationSupportDirectory();
  final openedInstances = Isar.instanceNames;

  debugPrint(
    'Isar prepared at: ${appDirectory.path}, opened instances: $openedInstances',
  );

  // TODO: 注册 schema 后在此处调用 Isar.open(...)
}
