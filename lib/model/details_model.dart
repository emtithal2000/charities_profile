/// Model for charity details from https://api.aonk.app/charities/{id}
class CharityDetails {
  final bool active;
  final int boxCount;
  final String boxType;
  final int charityId;
  final String contactName;
  final String contactNo;
  final String contractAttachment;
  final String description;
  final String email;
  final String location;
  final String masterName;
  final String masterNo;
  final String nameAr;
  final String nameEn;
  final String projectName;
  final double ratePerTon;
  final String refranceCode;
  final String username;
  final String validFrom;
  final String validTo;

  const CharityDetails({
    required this.active,
    required this.boxCount,
    required this.boxType,
    required this.charityId,
    required this.contactName,
    required this.contactNo,
    required this.contractAttachment,
    required this.description,
    required this.email,
    required this.location,
    required this.masterName,
    required this.masterNo,
    required this.nameAr,
    required this.nameEn,
    required this.projectName,
    required this.ratePerTon,
    required this.refranceCode,
    required this.username,
    required this.validFrom,
    required this.validTo,
  });

  factory CharityDetails.fromJson(Map<String, dynamic> json) {
    return CharityDetails(
      active: json['active'] as bool? ?? false,
      boxCount: json['box_count'] as int? ?? 0,
      boxType: json['box_type'] as String? ?? '',
      charityId: json['charity_id'] as int? ?? 0,
      contactName: json['contact_name'] as String? ?? '',
      contactNo: json['contact_no'] as String? ?? '',
      contractAttachment: json['contract_attachment'] as String? ?? '',
      description: json['description'] as String? ?? '',
      email: json['email'] as String? ?? '',
      location: json['location'] as String? ?? '',
      masterName: json['master_name'] as String? ?? '',
      masterNo: json['master_no'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      nameEn: json['name_en'] as String? ?? '',
      projectName: json['project_name'] as String? ?? '',
      ratePerTon: (json['rate_per_ton'] as num?)?.toDouble() ?? 0.0,
      refranceCode: json['refrance_code'] as String? ?? '',
      username: json['username'] as String? ?? '',
      validFrom: json['valid_from'] as String? ?? '',
      validTo: json['valid_to'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'active': active,
      'box_count': boxCount,
      'box_type': boxType,
      'charity_id': charityId,
      'contact_name': contactName,
      'contact_no': contactNo,
      'contract_attachment': contractAttachment,
      'description': description,
      'email': email,
      'location': location,
      'master_name': masterName,
      'master_no': masterNo,
      'name_ar': nameAr,
      'name_en': nameEn,
      'project_name': projectName,
      'rate_per_ton': ratePerTon,
      'refrance_code': refranceCode,
      'username': username,
      'valid_from': validFrom,
      'valid_to': validTo,
    };
  }
}
