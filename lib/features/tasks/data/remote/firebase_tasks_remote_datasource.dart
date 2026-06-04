import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/task_entity.dart';

class FirebaseTasksRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<TaskEntity>> getTasks(String userId) async {
    try {
      // Auditoría: Logs solicitados para depuración
      print('UID actual: $userId');

      final snapshot = await _firestore
          .collection('tasks')
          .where('userId', isEqualTo: userId)
          .get();

      print('Tareas encontradas en Firestore: ${snapshot.docs.length}');

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return TaskEntity(
          id: doc.id,
          title: data['title'] ?? '',
          description: data['description'] ?? '',
          completed: data['completed'] ?? false,
          userId: data['userId'] ?? '',
        );
      }).toList();
    } catch (e) {
      print('Error en getTasks: $e');
      rethrow;
    }
  }

  Future<void> createTask(TaskEntity task) async {
    try {
      await _firestore.collection('tasks').add({
        'title': task.title,
        'description': task.description,
        'completed': task.completed,
        'userId': task.userId,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateTask(TaskEntity task) async {
    try {
      await _firestore.collection('tasks').doc(task.id).update({
        'title': task.title,
        'description': task.description,
        'completed': task.completed,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _firestore.collection('tasks').doc(taskId).delete();
    } catch (e) {
      rethrow;
    }
  }
}
