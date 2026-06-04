import '../repositories/tasks_repository.dart';

class DeleteTaskUseCase {
  final TasksRepository repository;

  DeleteTaskUseCase(this.repository);

  Future<void> execute(String taskId) {
    return repository.deleteTask(taskId);
  }
}
