import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../remote/firebase_tasks_remote_datasource.dart';

class TasksRepositoryImpl implements TasksRepository {
  final FirebaseTasksRemoteDataSource remoteDataSource;

  TasksRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<TaskEntity>> getTasks(String userId) {
    return remoteDataSource.getTasks(userId);
  }

  @override
  Future<void> createTask(TaskEntity task) {
    return remoteDataSource.createTask(task);
  }

  @override
  Future<void> updateTask(TaskEntity task) {
    return remoteDataSource.updateTask(task);
  }

  @override
  Future<void> deleteTask(String taskId) {
    return remoteDataSource.deleteTask(taskId);
  }
}
