// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AyahModelAdapter extends TypeAdapter<AyahModel> {
  @override
  final int typeId = 3;

  @override
  AyahModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AyahModel(
      number: (fields[0] as num).toInt(),
      text: fields[1] == null ? '' : fields[1] as String,
      audio: fields[2] == null ? '' : fields[2] as String,
      numberInSurah: (fields[3] as num).toInt(),
      juz: (fields[4] as num).toInt(),
      manzil: (fields[5] as num).toInt(),
      page: (fields[6] as num).toInt(),
      ruku: (fields[7] as num).toInt(),
      hizbQuarter: (fields[8] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, AyahModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.number)
      ..writeByte(1)
      ..write(obj.text)
      ..writeByte(2)
      ..write(obj.audio)
      ..writeByte(3)
      ..write(obj.numberInSurah)
      ..writeByte(4)
      ..write(obj.juz)
      ..writeByte(5)
      ..write(obj.manzil)
      ..writeByte(6)
      ..write(obj.page)
      ..writeByte(7)
      ..write(obj.ruku)
      ..writeByte(8)
      ..write(obj.hizbQuarter);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AyahModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
