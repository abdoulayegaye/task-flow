import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskCard extends ConsumerWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  Color _priorityColor(ColorScheme cs) => switch (task.priority) {
        'high' => cs.error,
        'medium' => cs.tertiary,
        _ => cs.secondary,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go('/tasks/${task.id}', extra: task),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Row(
            children: [
              Checkbox(
                value: task.isCompleted,
                onChanged: (_) =>
                    ref.read(taskProvider.notifier).toggleTask(task),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero pour la transition vers l'écran de détail
                    Hero(
                      tag: 'task-title-${task.id}',
                      child: Material(
                        color: Colors.transparent,
                        child: Text(
                          task.title,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                        ),
                      ),
                    ),
                    if (task.description != null &&
                        task.description!.isNotEmpty)
                      Text(
                        task.description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Indicateur de priorité
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _priorityColor(cs),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}
