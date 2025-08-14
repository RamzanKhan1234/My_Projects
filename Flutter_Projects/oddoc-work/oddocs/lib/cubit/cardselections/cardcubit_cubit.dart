// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/models/cardotpgenrate.dart';
import 'package:oddoc/models/cardselection.dart';
import 'package:oddoc/models/cardvarifyotp.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheet.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiv.dart';
part 'cardcubit_state.dart';

class CardcubitCubit extends Cubit<CardcubitState> {
  CardcubitCubit() : super(CardcubitInitial());

  String? cardtransacrtionid;
  String? gcardtype;

  selectsilvercard(String value) {
    gcardtype = value;
    print(gcardtype);
  }

  selectgoldcard(String value) {
    gcardtype = value;
    print(gcardtype);
  }

  selectlatinum(String value) {
    gcardtype = value;
    print(gcardtype);
  }

  String? cardtype;

  cardSelection(BuildContext context) {
    emit(CardcubitLoading());
    ApiService().cardselection(gcardtype.toString()).then(
      (value) {
        // value.message.toString();
        emit(CardcubitLoaded(value));
        if (value != null) {
          print(value.message);
          print(value.price);
          print(value.type);
          print(value.validity);
          cardtype = value.type.toString();
          if (value.message.toString() == "Card Selected.") {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    child: const CustomBottomSheets());
              },
            );
          } else if (value.message.toString() ==
              "Card already selected by the user") {
            Fluttertoast.showToast(msg: "Card already selected by the user");
          }
        }
      },
    );
  }

  generateotp(BuildContext context) {
    emit(Cardcubitgenrateotploading());
    ApiService().cardselectionotpgen(gcardtype.toString()).then(
      (value) {
        // value.message.toString();
        emit(Cardcubitgenrateotploaded(value));
        if (value != null) {
          print(value.message);
          // print(value.price);
          // print(value.type);
          // print(value.validity);
          // cardtype = value.type.toString();
          if (value.message.toString().isNotEmpty) {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    child: const CustomBottomSheetsII());
              },
            );
          } else if (value.message.toString() ==
              "Card already selected by the user") {
            Fluttertoast.showToast(msg: "Card already selected by the user");
          }
        }
      },
    );
  }

  verifycardotp(BuildContext context) {
    emit(CardcubitvarifyotpLoading());
    ApiService().cardvarifyotp(gcardtype.toString()).then(
      (value) {
        // value.message.toString();
        emit(CardcubitvarifyotpLoaded(value));
        if (value != null) {
          print(value.message);
          // print(value.price);
          // print(value.type);
          // print(value.validity);
          // cardtype = value.type.toString();
          if (value.message.toString() ==
              "Verification transaction not found") {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    child: const CustomBottomSheetsIII());
              },
            );
          } else if (value.message.toString() ==
              "Card already selected by the user") {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    child: const CustomBottomSheetIV());
              },
            );
            Fluttertoast.showToast(msg: "Card already selected by the user");
          }
        }
      },
    );
  }
}
