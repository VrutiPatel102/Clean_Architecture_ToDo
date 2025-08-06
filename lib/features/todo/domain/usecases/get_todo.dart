import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';
import 'package:clean_archite_todo/features/todo/domain/repositories/todo_repository.dart';

class GetTodos {
  final TodoRepository repository;

  GetTodos(this.repository);

  Future<List<Todo>> call() async {
    return await repository.getTodos();
  }
}
