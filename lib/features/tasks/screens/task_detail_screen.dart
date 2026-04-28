import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskDetailScreen extends ConsumerWidget {
  final Task task;
  const TaskDetailScreen({super.key, required this.task});

  String _priorityLabel(String p) => switch (p) {
        'high' => 'Haute',
        'medium' => 'Moyenne',
        _ => 'Basse',
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Modifier',
            onPressed: () =>
                context.go('/tasks/${task.id}/edit', extra: task),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: cs.error),
            tooltip: 'Supprimer',
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Supprimer ?'),
                  content:
                      Text('Supprimer « ${task.title} » définitivement ?'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Annuler')),
                    FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Supprimer')),
                  ],
                ),
              );
              if (ok == true) {
                await ref.read(taskProvider.notifier).deleteTask(task.id!);
                if (context.mounted) context.go('/tasks');
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre avec Hero (animation de la liste vers le détail)
            Hero(
              tag: 'task-title-${task.id}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  task.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Chips d'info
            _InfoRow(
              icon: task.isCompleted
                  ? Icons.check_circle_outline
                  : Icons.radio_button_unchecked,
              label: task.isCompleted ? 'Terminée' : 'En cours',
              color: task.isCompleted ? cs.primary : cs.tertiary,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.flag_outlined,
              label: 'Priorité : ${_priorityLabel(task.priority)}',
              color: cs.secondary,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.calendar_today_outlined,
              label:
                  'Créée le ${task.createdAt.day.toString().padLeft(2, '0')}/${task.createdAt.month.toString().padLeft(2, '0')}/${task.createdAt.year}',
              color: cs.outline,
            ),

            if (task.description != null && task.description!.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text('Description',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(task.description!),
            ],

            const SizedBox(height: 32),

            // AnimatedContainer selon le statut (S9)
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: task.isCompleted
                    ? cs.primaryContainer
                    : cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    task.isCompleted
                        ? Icons.celebration_outlined
                        : Icons.pending_actions_outlined,
                    color: task.isCompleted
                        ? cs.onPrimaryContainer
                        : cs.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    task.isCompleted
                        ? 'Tâche accomplie !'
                        : 'À réaliser',
                    style: TextStyle(
                      color: task.isCompleted
                          ? cs.onPrimaryContainer
                          : cs.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoRow(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Text(label,
            style: TextStyle(color: color, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
