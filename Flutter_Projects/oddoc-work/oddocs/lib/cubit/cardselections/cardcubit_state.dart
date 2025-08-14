part of 'cardcubit_cubit.dart';

@immutable
sealed class CardcubitState {}

final class CardcubitInitial extends CardcubitState {}

final class CardcubitLoading extends CardcubitState {}

final class CardcubitLoaded extends CardcubitState {
  final CardSelectionModel? cardSelectionModel;
  CardcubitLoaded(this.cardSelectionModel);
}

final class CardcubitError extends CardcubitState {
  final String error;
  CardcubitError(this.error);
}

final class Cardcubitgenrateotploading extends CardcubitState {}

final class Cardcubitgenrateotploaded extends CardcubitState {
  final CardOtpGenrate? cardOtpGenrate;
  Cardcubitgenrateotploaded(this.cardOtpGenrate);
}

final class Cardcubitgenratotperror extends CardcubitState {
  final String error;
  Cardcubitgenratotperror(this.error);
}

final class CardcubitvarifyotpLoading extends CardcubitState {}

final class CardcubitvarifyotpLoaded extends CardcubitState {
  final CardVarifyOtp? cardVarifyOtp;
  CardcubitvarifyotpLoaded(this.cardVarifyOtp);
}

final class CardcubitVarifyError extends CardcubitState {
  final String error;
  CardcubitVarifyError(this.error);
}
