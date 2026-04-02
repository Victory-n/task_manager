import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/task.dart';
import '../services/storage_service.dart';
import 'search_provider.dart';

// Provide the singleton instance of the StorageService
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

// Provides the task list and handles business logic
final taskListProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return TaskNotifier(storageService);
});

class TaskNotifier extends StateNotifier<List<Task>> {
  final StorageService _storageService;

  TaskNotifier(this._storageService) : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    state = _storageService.getTasks();
  }

  Future<void> addTask(String title, String description) async {
    final newTask = Task(title: title, description: description);
    await _storageService.saveTask(newTask);
    state = [...state, newTask];
  }

  Future<void> updateTask(Task updatedTask) async {
    await _storageService.saveTask(updatedTask);
    state = [
      for (final task in state)
        if (task.id == updatedTask.id) updatedTask else task,
    ];
  }

  Future<void> toggleTaskCompletion(String id) async {
    final taskIndex = state.indexWhere((task) => task.id == id);
    if (taskIndex >= 0) {
      final task = state[taskIndex];
      final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
      await _storageService.saveTask(updatedTask);
      state = [
        for (final t in state)
          if (t.id == id) updatedTask else t,
      ];
    }
  }

  Future<void> deleteTask(String id) async {
    await _storageService.deleteTask(id);
    state = state.where((task) => task.id != id).toList();
  }
}

// Derived provider that filters tasks based on the search query
final filteredTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskListProvider);
  final searchQuery = ref.watch(searchProvider).toLowerCase();

  if (searchQuery.isEmpty) {
    return tasks;
  }

  return tasks.where((task) {
    return task.title.toLowerCase().contains(searchQuery) ||
           task.description.toLowerCase().contains(searchQuery);
  }).toList();
});
