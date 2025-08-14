part of 'documentvarification_cubit.dart';

@immutable
sealed class DocumentvarificationState {}

final class DocumentvarificationInitial extends DocumentvarificationState {}

final class FrontimgLoading extends DocumentvarificationState {}

final class DocumentIdCardLoading extends DocumentvarificationState {
  // final String idcard;
  // DocumentIdCardLoading(this.idcard);
}

final class DocumentIdCard extends DocumentvarificationState {
  final String idcard;
  DocumentIdCard(this.idcard);
}

final class DocumentPassportLoading extends DocumentvarificationState {
  // final String passport;
  // DocumentPassportLoading(this.passport);
}

final class DocumentPassport extends DocumentvarificationState {
  final String passport;
  DocumentPassport(this.passport);
}

final class DocumentDrivingLoading extends DocumentvarificationState {
  // final String driving;
  // DocumentDrivingLoading(this.driving);
}

final class DocumentDriving extends DocumentvarificationState {
  final String driving;
  DocumentDriving(this.driving);
}

final class DocumentCheckGcard extends DocumentvarificationState {
  final String gcard;
  DocumentCheckGcard(this.gcard);
}

final class FrontimgLoaded extends DocumentvarificationState {
  final File selectimage;
  FrontimgLoaded(this.selectimage);
}

// final class Frontimgimageempty extends DocumentvarificationState {}

final class Frontimgerror extends DocumentvarificationState {
  final String error;
  Frontimgerror(this.error);
}

final class BackimageLoading extends DocumentvarificationState {}

final class BackimageLoaded extends DocumentvarificationState {
  final File selectimagesecond;
  final File forntimg;
  BackimageLoaded(
    this.selectimagesecond,
    this.forntimg,
  );
}

final class Backimageerror extends DocumentvarificationState {
  final String error;
  Backimageerror(this.error);
}

final class FrontimageFrontimagepath extends DocumentvarificationState {
  final File frontimagepath;
  FrontimageFrontimagepath(this.frontimagepath);
}

final class BackimageFrontimagepath extends DocumentvarificationState {
  final File backimagepath;
  BackimageFrontimagepath(this.backimagepath);
}

final class DocumentvarificationLoading extends DocumentvarificationState {}

final class DocumentvarificationLoaded extends DocumentvarificationState {
  final DocumentVarification? documentVarification;
  DocumentvarificationLoaded(this.documentVarification);
}

final class DocumentvarificationError extends DocumentvarificationState {
  final String error;
  DocumentvarificationError(this.error);
}

final class Documentvarificationinamgelogic extends DocumentvarificationState {
  final File? imagefile;
  Documentvarificationinamgelogic(this.imagefile);
}

final class DocumentvarificationSuccessfull extends DocumentvarificationState {
  final String path;
  DocumentvarificationSuccessfull(this.path);
}

// enum RadioButtonOption {
//   firstOption,
//   secondOption,
//   thirdOption,
// }

final class DocumentCardType extends DocumentvarificationState {
  final RadioButtonOption selectedCardType;
  DocumentCardType(this.selectedCardType);
}
