class AdminViewTeacherDetM {
  int? id;
  String? age;
  String? teacherid;
  String? address;
  String? cnicNo;
  String? salary;
  String? imageOne;
  String? imageTwo;
  String? pdfFile;
  String? userId;
  String? createdAt;
  String? updatedAt;

  AdminViewTeacherDetM({
    this.id,
    this.age,
    this.teacherid,
    this.address,
    this.cnicNo,
    this.salary,
    this.imageOne,
    this.imageTwo,
    this.pdfFile,
    this.userId,
    this.createdAt,
    this.updatedAt,
  });

  AdminViewTeacherDetM.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    age = json['age'].toString();
    teacherid = json['teacherid'];
    address = json['address'];
    cnicNo = json['cnic_no'];
    salary = json['salary'];
    imageOne = json['image_one'];
    imageTwo = json['image_two'];
    pdfFile = json['pdf_file'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['age'] = age;
    data['teacherid'] = teacherid;
    data['address'] = address;
    data['cnic_no'] = cnicNo;
    data['salary'] = salary;
    data['image_one'] = imageOne;
    data['image_two'] = imageTwo;
    data['pdf_file'] = pdfFile;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
