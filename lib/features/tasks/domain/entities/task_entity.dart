class TaskEntity {
  final String id;
  final String title;
  final String description;
  final bool completed;
  final String userId;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.completed,
    required this.userId,
  });
}
