class DoctorListModel {
  List<Profiles>? profiles;

  DoctorListModel({this.profiles});

  DoctorListModel.fromJson(Map<String, dynamic> json) {
    if (json['profiles'] != null) {
      profiles = <Profiles>[];
      json['profiles'].forEach((v) {
        profiles!.add(Profiles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (profiles != null) {
      data['profiles'] = profiles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Profiles {
  int? id;
  String? firstName;
  String? lastName;
  String? image;
  String? title;
  String? city;
  String? specialization;
  String? education;
  int? waitTime;
  int? experienceYears;
  int? satisfiedPatients;
  String? createdAt;
  String? updatedAt;
  dynamic contactNumber; // Use dynamic instead of Null
  dynamic fee; // Use dynamic instead of Null
  dynamic pmdcNumber; // Use dynamic instead of Null

  Profiles({
    this.id,
    this.firstName,
    this.lastName,
    this.image,
    this.title,
    this.city,
    this.specialization,
    this.education,
    this.waitTime,
    this.experienceYears,
    this.satisfiedPatients,
    this.createdAt,
    this.updatedAt,
    this.contactNumber,
    this.fee,
    this.pmdcNumber,
  });

  Profiles.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    image = json['image'];
    title = json['title'];
    city = json['city'];
    specialization = json['specialization'];
    education = json['education'];
    waitTime = json['wait_time'];
    experienceYears = json['experience_years'];
    satisfiedPatients = json['satisfied_patients'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    contactNumber = json['contact_number'];
    fee = json['fee'];
    pmdcNumber = json['pmdc_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['image'] = image;
    data['title'] = title;
    data['city'] = city;
    data['specialization'] = specialization;
    data['education'] = education;
    data['wait_time'] = waitTime;
    data['experience_years'] = experienceYears;
    data['satisfied_patients'] = satisfiedPatients;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['contact_number'] = contactNumber;
    data['fee'] = fee;
    data['pmdc_number'] = pmdcNumber;
    return data;
  }
}
