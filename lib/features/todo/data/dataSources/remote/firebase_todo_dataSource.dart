import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:clean_archite_todo/features/todo/data/dataSources/todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/data/model/firebase_todo_model.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';

class FirebaseTodoDataSource implements TodoDataSource {
  final CollectionReference todosRef = FirebaseFirestore.instance.collection(
    'todos',
  );

  @override
  Future<List<Todo>> fetchTodos() async {
    final snapshot = await todosRef.get();
    return snapshot.docs
        .map(
          (doc) => FirebaseTodoModel.fromMap(
            doc.id,
            doc.data() as Map<String, dynamic>,
          ).toEntity(),
        )
        .toList();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    final model = FirebaseTodoModel.fromEntity(todo);
    await todosRef.doc(model.id).set(model.toMap());
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final model = FirebaseTodoModel.fromEntity(todo);
    await todosRef.doc(model.id).update(model.toMap());
  }

  @override
  Future<void> deleteTodo(String id) async {
    await todosRef.doc(id).delete();
  }
}
