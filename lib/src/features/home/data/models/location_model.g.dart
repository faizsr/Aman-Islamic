// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationModelAdapter extends TypeAdapter<LocationModel> {
  @override
  final int typeId = 1;

  @override
  LocationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationModel(
      fullAddress: fields[0] == null ? '' : fields[0] as String,
      street: fields[1] == null ? '' : fields[1] as String,
      neighborhood: fields[2] == null ? '' : fields[2] as String,
      postcode: fields[3] == null ? '' : fields[3] as String,
      locality: fields[4] == null ? '' : fields[4] as String,
      place: fields[5] == null ? '' : fields[5] as String,
      district: fields[6] == null ? '' : fields[6] as String,
      region: fields[7] == null ? '' : fields[7] as String,
      regionCode: fields[8] == null ? '' : fields[8] as String,
      country: fields[9] == null ? '' : fields[9] as String,
      countryCode: fields[10] == null ? '' : fields[10] as String,
      latitude: fields[11] == null ? 0 : (fields[11] as num).toDouble(),
      longitude: fields[12] == null ? 0 : (fields[12] as num).toDouble(),
    );
  }

  @override
  void write(BinaryWriter writer, LocationModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.fullAddress)
      ..writeByte(1)
      ..write(obj.street)
      ..writeByte(2)
      ..write(obj.neighborhood)
      ..writeByte(3)
      ..write(obj.postcode)
      ..writeByte(4)
      ..write(obj.locality)
      ..writeByte(5)
      ..write(obj.place)
      ..writeByte(6)
      ..write(obj.district)
      ..writeByte(7)
      ..write(obj.region)
      ..writeByte(8)
      ..write(obj.regionCode)
      ..writeByte(9)
      ..write(obj.country)
      ..writeByte(10)
      ..write(obj.countryCode)
      ..writeByte(11)
      ..write(obj.latitude)
      ..writeByte(12)
      ..write(obj.longitude);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
