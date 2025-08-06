import 'package:clean_archite_todo/features/todo/data/dataSources/todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';
import 'package:clean_archite_todo/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoDataSource localDataSource;
  final TodoDataSource remoteDataSource;

  TodoRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<List<Todo>> getTodos() async {
    return await localDataSource.fetchTodos();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    await localDataSource.addTodo(todo);
    await remoteDataSource.addTodo(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    await localDataSource.updateTodo(todo);
    await remoteDataSource.updateTodo(todo);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await localDataSource.deleteTodo(id);
    await remoteDataSource.deleteTodo(id);
  }
}
