import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Time Fixer')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('时光修复师', style: Theme.of(context).textTheme.headlineMedium),
            const Gap(10),
            const Text('专注计时 · 文物修复 · 应用锁'),
            const Gap(24),
            ElevatedButton(
              onPressed: () => context.go('/focus'),
              child: const Text('进入专注计时'),
            ),
            const Gap(12),
            OutlinedButton(
              onPressed: () => context.go('/gallery'),
              child: const Text('进入博物馆'),
            ),
          ],
        ),
      ),
    );
  }
}
