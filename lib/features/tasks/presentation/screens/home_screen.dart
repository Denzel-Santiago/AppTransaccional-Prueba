import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/task_entity.dart';
import '../viewmodel/tasks_viewmodel.dart';
import '../components/task_card.dart';
import 'package:apptransaccional/shared/navigation/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Cargamos las tareas al iniciar la pantalla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TasksViewModel>().fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TasksViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Tareas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await viewModel.logout();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: _buildBody(viewModel),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.taskForm);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(TasksViewModel viewModel) {
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (viewModel.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 16),
              Text(
                'Error al cargar tareas:\n${viewModel.errorMessage}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: viewModel.fetchTasks,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (viewModel.tasks.isEmpty) {
      return RefreshIndicator(
        onRefresh: viewModel.fetchTasks,
        child: ListView(
          children: const [
            SizedBox(height: 200),
            Center(child: Text('No hay tareas')),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: viewModel.fetchTasks,
      child: ListView.builder(
        itemCount: viewModel.tasks.length,
        itemBuilder: (context, index) {
          final task = viewModel.tasks[index];
          return TaskCard(
            task: task,
            onEdit: () {
              Navigator.pushNamed(
                context,
                AppRoutes.taskForm,
                arguments: task,
              );
            },
            onDelete: () => viewModel.deleteTask(task.id),
            onToggleComplete: (value) {
              viewModel.updateTask(
                TaskEntity(
                  id: task.id,
                  title: task.title,
                  description: task.description,
                  completed: value ?? false,
                  userId: task.userId,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
