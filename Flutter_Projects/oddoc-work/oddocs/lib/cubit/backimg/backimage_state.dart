part of 'backimage_cubit.dart';

@immutable
sealed class BackimageState {}

final class BackimageInitial extends BackimageState {}

final class BackimageLoading extends BackimageState {}

final class BackimageLoaded extends BackimageState {
  final File selectimagesecond;
  BackimageLoaded(this.selectimagesecond);
}

final class Backimageerror extends BackimageState {
  final String error;
  Backimageerror(this.error);
}
