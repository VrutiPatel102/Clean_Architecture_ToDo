import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';

abstract class TodoDataSource {
  Future<List<Todo>> fetchTodos();
  Future<void> addTodo(Todo todo);
  Future<void> updateTodo(Todo todo);
  Future<void> deleteTodo(String id);
}
