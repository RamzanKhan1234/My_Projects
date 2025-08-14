part of 'authcubit_cubit.dart';

@immutable
sealed class AuthcubitState {}

final class AuthcubitInitial extends AuthcubitState {}

final class EmailLoading extends AuthcubitState {}

final class EmailLoaded extends AuthcubitState {
  final EmailCheckModel? emailCheckModel;
  EmailLoaded(this.emailCheckModel);
}

final class EmailError extends AuthcubitState {
  final String error;
  EmailError(this.error);
}

final class LoginLoading extends AuthcubitState {}

final class LoginLoaded extends AuthcubitState {
  final LoginModel? loginModel;
  LoginLoaded(this.loginModel);
}

final class Loginerror extends AuthcubitState {
  final String error;
  Loginerror(this.error);
}

final class Loginstoretoken extends AuthcubitState {
  final String token;
  Loginstoretoken(this.token);
}

final class SignupLoading extends AuthcubitState {
  // final String emails;
  // SingupLoading(this.emails);
}

// final class SignupLoadingState extends AuthcubitState {
//   // final UserRegistrationModel? userRegistrationModel;
//   // SignupLoadedState(this.userRegistrationModel);
// }

final class SignupLoadedState extends AuthcubitState {
  final UserRegistrationModel? userRegistrationModel;
  SignupLoadedState(this.userRegistrationModel);
}

final class SignuperrorState extends AuthcubitState {
  final String? error;
  SignuperrorState(this.error);
}
