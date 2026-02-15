import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import 'focus_controller.dart';

class FocusScreen extends ConsumerWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionState = ref.watch(focusControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Focus Timer')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('当前会话', style: Theme.of(context).textTheme.headlineMedium),
            const Gap(12),
            sessionState.when(
              data: (session) {
                if (session == null) {
                  return const Text('暂无专注会话');
                }

                return Text(
                  'ID: ${session.id}\n时长: ${session.duration.inMinutes} 分钟\n完成: ${session.isCompleted}',
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (error, _) => Text('加载失败: $error'),
            ),
            const Gap(24),
            ElevatedButton(
              onPressed: () {
                ref.read(focusControllerProvider.notifier).startFocus();
              },
              child: const Text('开始 25 分钟专注'),
            ),
          ],
        ),
      ),
    );
  }
}
