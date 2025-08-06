import 'package:hive/hive.dart';
import 'package:clean_archite_todo/features/todo/data/dataSources/todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/data/model/hive_todo_model.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';

class HiveTodoDataSource implements TodoDataSource {
  static const String boxName = 'todos';

  @override
  Future<List<Todo>> fetchTodos() async {
    final box = await Hive.openBox<HiveTodoModel>(boxName);
    return box.values.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addTodo(Todo todo) async {
    final box = await Hive.openBox<HiveTodoModel>(boxName);
    await box.put(todo.id, HiveTodoModel.fromEntity(todo));
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final box = await Hive.openBox<HiveTodoModel>(boxName);
    await box.put(todo.id, HiveTodoModel.fromEntity(todo));
  }

  @override
  Future<void> deleteTodo(String id) async {
    final box = await Hive.openBox<HiveTodoModel>(boxName);
    await box.delete(id);
  }
}
