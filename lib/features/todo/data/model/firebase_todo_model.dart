import 'package:clean_archite_todo/features/todo/domain/entities/todo.dart';

class FirebaseTodoModel {
  final String id;
  final String title;
  final bool isCompleted;

  FirebaseTodoModel({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  factory FirebaseTodoModel.fromMap(String id, Map<String, dynamic> map) {
    return FirebaseTodoModel(
      id: id,
      title: map['title'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'isCompleted': isCompleted};
  }

  Todo toEntity() => Todo(id: id, title: title, isCompleted: isCompleted);

  factory FirebaseTodoModel.fromEntity(Todo todo) => FirebaseTodoModel(
    id: todo.id,
    title: todo.title,
    isCompleted: todo.isCompleted,
  );
}
