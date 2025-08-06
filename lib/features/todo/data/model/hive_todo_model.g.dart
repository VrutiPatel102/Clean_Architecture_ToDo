// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_todo_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveTodoModelAdapter extends TypeAdapter<HiveTodoModel> {
  @override
  final int typeId = 0;

  @override
  HiveTodoModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveTodoModel(
      id: fields[0] as String,
      title: fields[1] as String,
      isCompleted: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, HiveTodoModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveTodoModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
