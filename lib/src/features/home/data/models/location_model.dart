import 'package:hive_ce/hive.dart';

part 'location_model.g.dart';

@HiveType(typeId: 1)
class LocationModel {
  @HiveField(0)
  final String fullAddress;
  @HiveField(1)
  final String street;
  @HiveField(2)
  final String neighborhood;
  @HiveField(3)
  final String postcode;
  @HiveField(4)
  final String locality;
  @HiveField(5)
  final String place;
  @HiveField(6)
  final String district;
  @HiveField(7)
  final String region;
  @HiveField(8)
  final String regionCode;
  @HiveField(9)
  final String country;
  @HiveField(10)
  final String countryCode;
  @HiveField(11)
  double latitude;
  @HiveField(12)
  double longitude;

  LocationModel({
    this.fullAddress = '',
    this.street = '',
    this.neighborhood = '',
    this.postcode = '',
    this.locality = '',
    this.place = '',
    this.district = '',
    this.region = '',
    this.regionCode = '',
    this.country = '',
    this.countryCode = '',
    this.latitude = 0,
    this.longitude = 0,
  });

  factory LocationModel.fromJson(Map json) {
    final properties = json['properties'];
    final context = properties['context'];
    final geometry = json['geometry'];
    return LocationModel(
      fullAddress: properties['place_formatted'] ?? '',
      street: context['street'] != null ? context['street']['name'] : '',
      neighborhood: context['neighborhood'] != null
          ? context['neighborhood']['name'] ?? ''
          : '',
      postcode:
          context['postcode'] != null ? context['postcode']['name'] ?? '' : '',
      locality:
          context['locality'] != null ? context['locality']['name'] ?? '' : '',
      place: context['place'] != null ? context['place']['name'] ?? '' : '',
      district:
          context['district'] != null ? context['district']['name'] ?? '' : '',
      region: context['region'] != null ? context['region']['name'] ?? '' : '',
      regionCode: context['region'] != null
          ? context['region']['region_code'] ?? ''
          : '',
      country:
          context['country'] != null ? context['country']['name'] ?? '' : '',
      countryCode: context['country'] != null
          ? context['country']['country_code'] ?? ''
          : '',
      latitude: geometry != null ? geometry['coordinates'][1] : 0,
      longitude: geometry != null ? geometry['coordinates'][0] : 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'full_address': fullAddress,
        'street': street,
        'neighborhood': neighborhood,
        'postcode': postcode,
        'locality': locality,
        'place': place,
        'district': district,
        'region': region,
        'region_code': regionCode,
        'country': country,
        'country_code': countryCode,
        'latitude': latitude,
        'longitude': longitude,
      };
}
