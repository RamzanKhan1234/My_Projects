class BookAppointment {
  String? message;
  Appointment? appointment;

  BookAppointment({this.message, this.appointment});

  BookAppointment.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    appointment = json['appointment'] != null
        ? Appointment.fromJson(json['appointment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (appointment != null) {
      data['appointment'] = appointment!.toJson();
    }
    return data;
  }
}

class Appointment {
  String? doctorId;
  String? patientName;
  String? appointmentDate;
  String? appointmentType;
  String? prescription;
  String? notes;
  String? updatedAt;
  String? createdAt;
  int? id;

  Appointment(
      {this.doctorId,
      this.patientName,
      this.appointmentDate,
      this.appointmentType,
      this.prescription,
      this.notes,
      this.updatedAt,
      this.createdAt,
      this.id});

  Appointment.fromJson(Map<String, dynamic> json) {
    doctorId = json['doctor_id'];
    patientName = json['patient_name'];
    appointmentDate = json['appointment_date'];
    appointmentType = json['appointment_type'];
    prescription = json['prescription'];
    notes = json['notes'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['doctor_id'] = doctorId;
    data['patient_name'] = patientName;
    data['appointment_date'] = appointmentDate;
    data['appointment_type'] = appointmentType;
    data['prescription'] = prescription;
    data['notes'] = notes;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
