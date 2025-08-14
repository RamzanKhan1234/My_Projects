part of 'profilepicture_cubit.dart';

@immutable
sealed class ProfilepictureState {}

final class ProfilepictureInitial extends ProfilepictureState {}

final class ProfilepictureLoading extends ProfilepictureState {}

final class ProfilepictureLoaded extends ProfilepictureState {
  final File imgpath;
  ProfilepictureLoaded(this.imgpath);
}

final class ProfilepictureError extends ProfilepictureState {
  final String error;
  ProfilepictureError(this.error);
}
