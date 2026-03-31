/// Model for the charity API response from https://api.aonk.app/charities_mobile/{id}
class SingleCharity {
  final CharityInfo charity;
  final City city;
  final String contactPhone;
  final Country country;
  final String descriptionAr;
  final String descriptionEn;
  final bool isnamed;
  final String logo;
  final String validFrom;
  final String validTo;
  final String website;

  const SingleCharity({
    required this.charity,
    required this.city,
    required this.contactPhone,
    required this.country,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.isnamed,
    required this.logo,
    required this.validFrom,
    required this.validTo,
    required this.website,
  });

  factory SingleCharity.fromJson(Map<String, dynamic> json) {
    return SingleCharity(
      charity: CharityInfo.fromJson(json['charity'] as Map<String, dynamic>),
      city: City.fromJson(json['city'] as Map<String, dynamic>),
      contactPhone: json['contact_phone'] as String? ?? '',
      country: Country.fromJson(json['country'] as Map<String, dynamic>),
      descriptionAr: json['description_ar'] as String? ?? '',
      descriptionEn: json['description_en'] as String? ?? '',
      isnamed: json['isnamed'] as bool? ?? false,
      logo: json['logo'] as String? ?? '',
      validFrom: json['valid_from'] as String? ?? '',
      validTo: json['valid_to'] as String? ?? '',
      website: json['website'] as String? ?? '',
    );
  }
}

class CharityInfo {
  final int id;
  final String nameAr;
  final String nameEn;

  const CharityInfo({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory CharityInfo.fromJson(Map<String, dynamic> json) {
    return CharityInfo(
      id: json['id'] as int? ?? 0,
      nameAr: json['name_ar'] as String? ?? '',
      nameEn: json['name_en'] as String? ?? '',
    );
  }
}

class City {
  final String cityAr;
  final String cityEn;
  final int id;

  const City({required this.cityAr, required this.cityEn, required this.id});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      cityAr: json['city_ar'] as String? ?? '',
      cityEn: json['city_en'] as String? ?? '',
      id: json['id'] as int? ?? 0,
    );
  }
}

class Country {
  final int id;
  final String nameAr;
  final String nameEn;

  const Country({required this.id, required this.nameAr, required this.nameEn});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'] as int? ?? 0,
      nameAr: json['name_ar'] as String? ?? '',
      nameEn: json['name_en'] as String? ?? '',
    );
  }
}
