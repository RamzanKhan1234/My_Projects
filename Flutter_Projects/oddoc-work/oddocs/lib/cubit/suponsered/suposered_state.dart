import 'package:flutter/foundation.dart';
import 'package:oddoc/models/supponsered.dart';

@immutable
sealed class SuposeredState {}

final class SuposeredInitial extends SuposeredState {}

final class SuposeredLoadingState extends SuposeredState {}

final class SuposeredLoadedState extends SuposeredState {
  final SuponseredModel? suponseredModel;
  SuposeredLoadedState(this.suponseredModel);
}

final class SuposeredErrorgState extends SuposeredState {
  final String error;
  SuposeredErrorgState(this.error);
}

final class SuponseredUserName extends SuposeredState {
  final String username;
  final String networkimg;
  final String fullname;
  SuponseredUserName(this.username, this.networkimg, this.fullname);
}

final class SuposeredLoadedName extends SuposeredState {
  final String name;
  SuposeredLoadedName(this.name);
}

final class SuposeredPictureState extends SuposeredState {
  final String? picturt;
  SuposeredPictureState(this.picturt);
}
