import '../entities/task_entity.dart';

abstract class TasksRepository {
  Future<List<TaskEntity>> getTasks(String userId);
  Future<void> createTask(TaskEntity task);
  Future<void> updateTask(TaskEntity task);
  Future<void> deleteTask(String taskId);
}
