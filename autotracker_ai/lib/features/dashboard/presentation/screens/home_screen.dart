import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:autotracker_ai/features/auth/data/auth_providers.dart';
import 'package:autotracker_ai/features/auth/presentation/controllers/auth_controller.dart';

/// Placeholder del Home. Se sustituirá por el Dashboard real en su iteración.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
        ],
      ),
      body: Center(
        child: Text(
          '¡Hola, ${user?.displayName ?? user?.email ?? 'conductor'}!',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
