class MosqueModel {
  final String name;
  final String fullAddress;
  final String street;
  final String neighborhood;
  final String postcode;
  final String locality;
  final String place;
  final String district;
  final String region;
  final String regionCode;
  final String country;
  final String countryCode;
  double latitude;
  double longitude;

  MosqueModel({
    this.name = '',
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

  factory MosqueModel.fromJson(Map json) {
    final properties = json['properties'];
    final context = properties['context'];
    final coordinates = properties['coordinates'];
    return MosqueModel(
      name: properties['name'],
      fullAddress: properties['full_address'],
      street: context['street'] != null ? context['street']['name'] : '',
      neighborhood: context['neighborhood'] != null
          ? context['neighborhood']['name']
          : '',
      postcode: context['postcode'] != null ? context['postcode']['name'] : '',
      locality: context['locality'] != null ? context['locality']['name'] : '',
      place: context['place'] != null ? context['place']['name'] : '',
      district: context['district'] != null ? context['district']['name'] : '',
      region: context['region'] != null ? context['region']['name'] : '',
      regionCode: context['region'] != null
          ? context['region']['region_code']
          : '',
      country: context['country'] != null ? context['country']['name'] : '',
      countryCode: context['country'] != null
          ? context['country']['country_code']
          : '',
      latitude: coordinates['latitude'],
      longitude: coordinates['longitude'],
    );
  }
}
