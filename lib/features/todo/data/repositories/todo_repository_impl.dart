import 'package:clean_archite_todo/features/todo/data/dataSources/todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/data/model/firebase_todo_model.dart';
import 'package:clean_archite_todo/features/todo/data/model/hive_todo_model.dart';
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
    final localTodos = await localDataSource.fetchTodos();
    return localTodos;
  }

  @override
  Future<void> addTodo(Todo todo) async {
    final localModel = HiveTodoModel.fromEntity(todo);
    final remoteModel = FirebaseTodoModel.fromEntity(todo);
    await localDataSource.addTodo(localModel);
    await remoteDataSource.addTodo(remoteModel);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final localModel = HiveTodoModel.fromEntity(todo);
    final remoteModel = FirebaseTodoModel.fromEntity(todo);
    await localDataSource.updateTodo(localModel);
    await remoteDataSource.updateTodo(remoteModel);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await localDataSource.deleteTodo(id);
    await remoteDataSource.deleteTodo(id);
  }
}
