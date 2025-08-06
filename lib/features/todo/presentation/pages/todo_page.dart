import 'package:clean_archite_todo/core/constants/app_colors.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';
import 'package:clean_archite_todo/features/todo/presentation/controller/todo_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodoPage extends StatelessWidget {
  final TextEditingController addController = TextEditingController();

  TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TodoController controller = Get.put(TodoController());
    controller.loadTodos();

    return Scaffold(
      appBar: _buildAppbar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                _buildAddTaskField(),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final text = addController.text.trim();
                    if (text.isNotEmpty) {
                      final todo = Todo(
                        id: DateTime.now().toIso8601String(),
                        title: text,
                        isCompleted: false,
                      );
                      controller.addNewTodo(todo);
                      addController.clear();
                    }
                  },
                  child: Text("Add", style: TextStyle(color: AppColor().black)),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.builder(
                itemCount: controller.todos.length,
                itemBuilder: (_, index) {
                  final todo = controller.todos[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: Checkbox(
                        value: todo.isCompleted,
                        activeColor: AppColor().grey,
                        onChanged: (value) {
                          final updated = Todo(
                            id: todo.id,
                            title: todo.title,
                            isCompleted: value ?? false,
                          );
                          controller.updateExistingTodo(updated);
                        },
                      ),
                      title: Text(
                        todo.title,
                        style: TextStyle(
                          decoration: todo.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, color: AppColor().blue),
                            onPressed: () {
                              _showEditDialog(context, todo, controller);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: AppColor().red),
                            onPressed: () => controller.deleteTodoById(todo.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      backgroundColor: AppColor().grey,
      title: Center(
        child: Text(
          "Todo App",
          style: TextStyle(
            color: AppColor().white,
            fontWeight: FontWeight.w700,
            fontSize: 29,
          ),
        ),
      ),
    );
  }

  Widget _buildAddTaskField() {
    return Expanded(
      child: TextField(
        controller: addController,
        decoration: const InputDecoration(
          hintText: "Enter task",
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    Todo todo,
    TodoController controller,
  ) {
    final editController = TextEditingController(text: todo.title);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(
          controller: editController,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () {
              final newTitle = editController.text.trim();
              if (newTitle.isNotEmpty) {
                controller.editTodoTitle(todo.id, newTitle);
                Navigator.of(context).pop();
              }
            },
            child: const Text("Save"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }
}
