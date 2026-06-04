import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';

class UpdateTaskUseCase {
  final TasksRepository repository;

  UpdateTaskUseCase(this.repository);

  Future<void> execute(TaskEntity task) {
    return repository.updateTask(task);
  }
}
