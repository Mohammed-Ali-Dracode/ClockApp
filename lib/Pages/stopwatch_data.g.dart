// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stopwatch_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StopwatchDataAdapter extends TypeAdapter<StopwatchData> {
  @override
  final int typeId = 0;

  @override
  StopwatchData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StopwatchData(
      name: fields[0] as String,
      elapsedTimeMicroseconds: fields[1] as int,
      isRunning: fields[2] as bool,
      startTime: fields[3] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, StopwatchData obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.elapsedTimeMicroseconds)
      ..writeByte(2)
      ..write(obj.isRunning)
      ..writeByte(3)
      ..write(obj.startTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StopwatchDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
