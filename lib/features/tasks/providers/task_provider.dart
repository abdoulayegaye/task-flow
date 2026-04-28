import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../../../core/services/database_service.dart';
import '../../../core/services/api_service.dart';

class TaskNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() => DatabaseService.getTasks();

  Future<void> addTask(Task task) async {
    final id = await DatabaseService.insertTask(task);
    state = AsyncData([task.copyWith(id: id), ...state.value ?? []]);
  }

  Future<void> updateTask(Task task) async {
    await DatabaseService.updateTask(task);
    state = AsyncData(
      (state.value ?? []).map((t) => t.id == task.id ? task : t).toList(),
    );
  }

  Future<void> deleteTask(int id) async {
    await DatabaseService.deleteTask(id);
    state = AsyncData(
      (state.value ?? []).where((t) => t.id != id).toList(),
    );
  }

  Future<void> toggleTask(Task task) =>
      updateTask(task.copyWith(isCompleted: !task.isCompleted));

  /// Importe les tâches depuis l'API REST et les insère en base locale.
  Future<void> syncFromApi() async {
    state = const AsyncLoading();
    try {
      final remote = await ApiService.fetchRemoteTasks();
      for (final t in remote) {
        await DatabaseService.insertTask(t);
      }
      state = AsyncData(await DatabaseService.getTasks());
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

final taskProvider =
    AsyncNotifierProvider<TaskNotifier, List<Task>>(TaskNotifier.new);
