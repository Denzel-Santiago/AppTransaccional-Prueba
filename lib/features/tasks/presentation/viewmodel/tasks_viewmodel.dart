import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../../auth/domain/usecases/logout_usecase.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TasksViewModel extends ChangeNotifier {
  final GetTasksUseCase getTasksUseCase;
  final CreateTaskUseCase createTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final LogoutUseCase logoutUseCase;

  TasksViewModel({
    required this.getTasksUseCase,
    required this.createTaskUseCase,
    required this.updateTaskUseCase,
    required this.deleteTaskUseCase,
    required this.logoutUseCase,
  });

  List<TaskEntity> _tasks = [];
  List<TaskEntity> get tasks => _tasks;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _errorMessage = value;
    notifyListeners();
  }

  Future<void> fetchTasks() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    _setLoading(true);
    _setError(null);
    try {
      _tasks = await getTasksUseCase.execute(userId);
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createTask(String title, String description) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return false;

    _setLoading(true);
    try {
      final task = TaskEntity(
        id: '',
        title: title,
        description: description,
        completed: false,
        userId: userId,
      );
      await createTaskUseCase.execute(task);
      await fetchTasks();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateTask(TaskEntity task) async {
    _setLoading(true);
    try {
      await updateTaskUseCase.execute(task);
      await fetchTasks();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteTask(String taskId) async {
    _setLoading(true);
    try {
      await deleteTaskUseCase.execute(taskId);
      await fetchTasks();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await logoutUseCase.execute();
  }
}
