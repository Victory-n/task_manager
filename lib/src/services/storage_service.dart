import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class StorageService {
  static const String _boxName = 'tasks_box';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskAdapter());
    await Hive.openBox<Task>(_boxName);
  }

  Box<Task> get _box => Hive.box<Task>(_boxName);

  List<Task> getTasks() {
    return _box.values.toList();
  }

  Future<void> saveTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await _box.delete(id);
  }
}
