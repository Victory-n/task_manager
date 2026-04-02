import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/providers/task_provider.dart';
import 'src/screens/task_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize the storage service manually before running the app
  // to ensure Hive is fully set up. We wait until we create the ProviderContainer
  // to initialize the service and pass it as an override to ProviderScope.
  final container = ProviderContainer();
  final storageService = container.read(storageServiceProvider);
  await storageService.init();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const TaskManagerApp(),
    ),
  );
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const TaskListScreen(),
    );
  }
}
