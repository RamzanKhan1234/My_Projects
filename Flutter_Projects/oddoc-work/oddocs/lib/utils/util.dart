
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SharedPreferences> _pref = SharedPreferences.getInstance();

//some constant variables for common usage
DateFormat dateFormat = DateFormat("MMM dd, yyyy");

String get getCurrentDate{
  return dateFormat.format(DateTime.now());
}

String get getCurrentTime {
  return DateFormat.jm().format(DateTime.now()).toString();
}

// get date as per eos/german format
String getDateOnlyFromDT(dateT){

  if(dateT != '' && dateT != null){
    var dateTime = DateFormat("yyyy-MM-dd").parse(dateT);
    var onlyDate = "${dateTime.day}.${dateTime.month}.${dateTime.year}";
    return onlyDate;
  }else{
    return '-';
  }
}
// get normal date for database
String getNormalDateOnlyFromDT(dateT){

  if(dateT != '' && dateT != null){
    var dateTime = DateFormat("yyyy-MM-dd").parse(dateT);
    var onlyDate = "${dateTime.year}-${dateTime.month}-${dateTime.day}";
    return onlyDate;
  }else{
    return '-';
  }
}


// convert from eos to database data
String getNormalDateFromEosDateOnlyFromDT(dateT){
  if(dateT != '' && dateT != null){
    var dateTime = DateFormat("dd.MM.yyyy").parse(dateT);
    var onlyDate = "${dateTime.year}-${dateTime.month}-${dateTime.day}";
    return onlyDate;
  }else{
    return '-';
  }
}

// from dd.mm.yyyy to yyyy.MM.dd 00:00
String getNormalDateFromEosDateTimeOnlyFromDT(dateT){
  if(dateT != '' && dateT != null){
    var dateTime = DateFormat("dd.MM.yyyy").parse(dateT);
    var onlyDate = "${dateTime.year}-${dateTime.month}-${dateTime.day} 00:00";
    return onlyDate;
  }else{
    return '-';
  }
}

String getDateTimeFromDT(dateT){
  if(dateT != '' && dateT != null){
    var dateTime = DateTime.parse(dateT);
    var onlyDate = "${dateTime.day}.${dateTime.month}.${dateTime.year} ${dateTime.hour}:${dateTime.second}";
    return onlyDate;
  }else{
    return '-';
  }
}


// Widget getTimeInHourMinSec(Duration duration){
//   String twoDigits(int n) => n.toString().padLeft(2, "0");
//   String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//   String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//   String twoDigitHours = twoDigits(duration.inHours);
//
//   return Text("$twoDigitHours:$twoDigitMinutes:$twoDigitSeconds", style: TextStyle(color: AppThemes.textSwatch[50], fontSize: 16.0),);
//
// }

String getTimeInHourMinData(Duration duration){
  String twoDigits(int n) => n.toString().padLeft(2, "0");
  String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
  String twoDigitHours = twoDigits(duration.inHours);

  return ("$twoDigitHours.$twoDigitMinutes");

}

// some style constants
const dateTextStyle = TextStyle(color: Colors.grey, fontSize: 16);
const homeTitleTextStyle = TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold);
const notificationTextStyle = TextStyle(color: Colors.white,fontSize: 12);
const cardTitleStyle = TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold);
const homeMainTitleH2 = TextStyle(fontSize: 30,color: Color.fromRGBO(175, 30, 75, 1),fontWeight: FontWeight.bold);
const homeMainTitleBlackBold = TextStyle(color: Colors.black, fontWeight: FontWeight.bold);
const normalTextStyle = TextStyle(color: Colors.grey, fontSize: 12);

extension ColorExtension on String {
  toFlutterColor() {
    var hexColor = replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }
}

extension Ex on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}


// common functions
void showErrorToast(msg){
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0
  );
}


void showSuccessToast(msg){
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 16.0
  );
}

void showNormalToast(msg){
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16.0
  );
}

/// internet state

Future<bool?> checkInternetConnection() async {
  final SharedPreferences prefs = await _pref;
  return prefs.getBool('isInterConnected');
}

Future<void> setInternetConnection(val) async {
  final SharedPreferences prefs = await _pref;
  prefs.setBool('isInterConnected', val);
}

/// internet state end

/// check logged in user token
Future<String> checkLoggedInToken() async {
  final SharedPreferences prefs = await _pref;
  return prefs.getString('token').toString();
}