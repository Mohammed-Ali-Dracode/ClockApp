// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TimerDataAdapter extends TypeAdapter<TimerData> {
  @override
  final int typeId = 1;

  @override
  TimerData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TimerData(
      name: fields[0] as String,
      durationInSeconds: fields[1] as int,
      isRunning: fields[2] as bool,
      startTime: fields[3] as DateTime?,
    )..initialDurationInSeconds = fields[4] as int?;
  }

  @override
  void write(BinaryWriter writer, TimerData obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.durationInSeconds)
      ..writeByte(2)
      ..write(obj.isRunning)
      ..writeByte(3)
      ..write(obj.startTime)
      ..writeByte(4)
      ..write(obj.initialDurationInSeconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimerDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
