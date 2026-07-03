// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_detail.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SetDetailAdapter extends TypeAdapter<SetDetail> {
  @override
  final int typeId = 2;

  @override
  SetDetail read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SetDetail(
      weight: fields[0] as int,
      reps: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SetDetail obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.weight)
      ..writeByte(1)
      ..write(obj.reps);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SetDetailAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
