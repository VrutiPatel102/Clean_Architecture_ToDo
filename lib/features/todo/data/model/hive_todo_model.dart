import 'package:hive/hive.dart';
import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';

part 'hive_todo_model.g.dart';

@HiveType(typeId: 0)
class HiveTodoModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final bool isCompleted;

  HiveTodoModel({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  Todo toEntity() => Todo(id: id, title: title, isCompleted: isCompleted);

  factory HiveTodoModel.fromEntity(Todo todo) {
    return HiveTodoModel(
      id: todo.id,
      title: todo.title,
      isCompleted: todo.isCompleted,
    );
  }
}
