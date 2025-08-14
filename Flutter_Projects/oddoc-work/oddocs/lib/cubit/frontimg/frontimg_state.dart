part of 'frontimg_cubit.dart';

@immutable
sealed class FrontimgState {}

final class FrontimgInitial extends FrontimgState {}

final class FrontimgLoading extends FrontimgState {}

final class FrontimgLoaded extends FrontimgState {
  final File selectimage;
  FrontimgLoaded(this.selectimage);
}

final class Frontimgerror extends FrontimgState {
  final String error;
  Frontimgerror(this.error);
}
