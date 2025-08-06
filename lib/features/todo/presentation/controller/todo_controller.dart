import 'package:clean_archite_todo/features/todo/data/dataSources/firebase_todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/data/dataSources/hive_todo_dataSource.dart';
import 'package:clean_archite_todo/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';
import 'package:clean_archite_todo/features/todo/domain/usecases/add_todo.dart';
import 'package:clean_archite_todo/features/todo/domain/usecases/delete_todo.dart';
import 'package:clean_archite_todo/features/todo/domain/usecases/get_todo.dart';
import 'package:clean_archite_todo/features/todo/domain/usecases/update_todo.dart';
import 'package:get/get.dart';

class TodoController extends GetxController {
  late final GetTodos getTodos;
  late final AddTodo addTodo;
  late final UpdateTodo updateTodo;
  late final DeleteTodo deleteTodo;

  var todos = <Todo>[].obs;

  @override
  void onInit() {
    super.onInit();
    final repository = TodoRepositoryImpl(
      localDataSource: HiveTodoDataSource(),
      remoteDataSource: FirebaseTodoDataSource(),
    );
    getTodos = GetTodos(repository);
    addTodo = AddTodo(repository);
    updateTodo = UpdateTodo(repository);
    deleteTodo = DeleteTodo(repository);
    loadTodos();
  }

  void loadTodos() async {
    todos.value = await getTodos();
  }

  void addNewTodo(Todo todo) async {
    await addTodo(todo);
    loadTodos();
  }

  void updateExistingTodo(Todo todo) async {
    await updateTodo(todo);
    loadTodos();
  }

  void deleteTodoById(String id) async {
    await deleteTodo(id);
    loadTodos();
  }

  void editTodoTitle(String id, String newTitle) async {
    final index = todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = todos[index];

      if (todo.isCompleted) return;

      final updatedTodo = Todo(
        id: id,
        title: newTitle,
        isCompleted: todo.isCompleted,
      );
      await updateTodo(updatedTodo);
      loadTodos();
    }
  }
}
