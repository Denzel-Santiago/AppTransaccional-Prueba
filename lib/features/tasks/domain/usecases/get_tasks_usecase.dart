import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';

class GetTasksUseCase {
  final TasksRepository repository;

  GetTasksUseCase(this.repository);

  Future<List<TaskEntity>> execute(String userId) {
    return repository.getTasks(userId);
  }
}
