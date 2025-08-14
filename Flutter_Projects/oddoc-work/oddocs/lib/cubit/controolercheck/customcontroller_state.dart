part of 'customcontroller_cubit.dart';

@immutable
sealed class CustomcontrollerState {}

final class CustomcontrollerInitial extends CustomcontrollerState {}

final class CustomcontrollerLoaded extends CustomcontrollerState {
  final TextEditingController emailcontroller;
  CustomcontrollerLoaded(this.emailcontroller);
}
