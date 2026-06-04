import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';

class CreateTaskUseCase {
  final TasksRepository repository;

  CreateTaskUseCase(this.repository);

  Future<void> execute(TaskEntity task) {
    return repository.createTask(task);
  }
}
