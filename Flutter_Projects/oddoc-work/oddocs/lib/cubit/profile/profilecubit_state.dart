part of 'profilecubit_cubit.dart';

@immutable
sealed class ProfilecubitState {}

final class ProfilecubitInitial extends ProfilecubitState {}

final class ProfilecubitLoading extends ProfilecubitState {}

final class ProfilecubitLoaded extends ProfilecubitState {
  final ProfileCreationModel? profilemodel;
  ProfilecubitLoaded(this.profilemodel);
}

final class Profilecubitsubmited extends ProfilecubitState {
  final Widget? widget;
  Profilecubitsubmited(this.widget);
}

final class ProfilecubitError extends ProfilecubitState {
  final String error;
  ProfilecubitError(this.error);
}

final class ProfilecubitLoadingiv extends ProfilecubitState {}

final class ProfilecubitLoadediv extends ProfilecubitState {
  final File filepath;
  ProfilecubitLoadediv(this.filepath);
}

final class ProfilecubitErroriv extends ProfilecubitState {
//   final String error;
//   ProfilecubitErrorI(this.error);
}

final class Profilecubitformvalidate extends ProfilecubitState {
  final String error;
  Profilecubitformvalidate(this.error);
}

final class ProfilepictureLoading extends ProfilecubitState {}

final class ProfilepictureLoaded extends ProfilecubitState {
  final File imgpath;
  ProfilepictureLoaded(this.imgpath);
}

final class ProfilepictureError extends ProfilecubitState {
  final String error;
  ProfilepictureError(this.error);
}
