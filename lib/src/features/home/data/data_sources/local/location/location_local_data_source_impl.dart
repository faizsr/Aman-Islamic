import 'dart:developer';

import 'package:aman_mobile/src/features/home/data/data_sources/local/location/location_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class LocationLocalDataSourceImpl implements LocationLocalDataSource {
  @override
  Future<LocationModel?> getLocation() async {
    var locationBox = Hive.lazyBox<LocationModel>('location');
    var location = await locationBox.get('data');
    if (location != null) return location;
    return null;
  }

  @override
  Future<void> saveLocation(LocationModel location) async {
    try {
      var locationBox = Hive.lazyBox<LocationModel>('location');
      await locationBox.put('data', location);
      log('Location saved successfully to hive DB');
    } catch (e) {
      log('Error in saving location to hive DB $e');
    }
  }
}
