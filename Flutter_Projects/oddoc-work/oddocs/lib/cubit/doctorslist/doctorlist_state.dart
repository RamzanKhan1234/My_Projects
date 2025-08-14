part of 'doctorlist_cubit.dart';

sealed class DoctorlistState {}

final class DoctorlistInitial extends DoctorlistState {}

final class DoctorlistLoading extends DoctorlistState {}

final class DoctorlistLoaded extends DoctorlistState {
  final DoctorListModel doctorApointmentList;
  DoctorlistLoaded(this.doctorApointmentList);
}

final class DoctorlistError extends DoctorlistState {}

final class Doctordate extends DoctorlistState {
  final String? date;
  Doctordate(this.date);
}

final class DoctorLoading extends DoctorlistState {}

final class DoctorLoaded extends DoctorlistState {
  final BookAppointment? bookAppointment;
  DoctorLoaded(this.bookAppointment);
}

final class DoctorError extends DoctorlistState {
  final String error;
  DoctorError(this.error);
}
