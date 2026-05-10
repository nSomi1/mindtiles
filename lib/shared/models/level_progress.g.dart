// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_progress.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LevelProgressAdapter extends TypeAdapter<LevelProgress> {
  @override
  final int typeId = 0;

  @override
  LevelProgress read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LevelProgress(
      levelId: fields[0] as int,
      completed: fields[1] as bool,
      stars: fields[2] as int,
      bestMoves: fields[3] as int,
      bestTime: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, LevelProgress obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.levelId)
      ..writeByte(1)
      ..write(obj.completed)
      ..writeByte(2)
      ..write(obj.stars)
      ..writeByte(3)
      ..write(obj.bestMoves)
      ..writeByte(4)
      ..write(obj.bestTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LevelProgressAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
