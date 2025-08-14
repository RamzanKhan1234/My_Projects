// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';

// import 'package:flutter/foundation.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// part 'datecubit_state.dart';

// class DatecubitCubit extends Cubit<DatecubitState> {
//   DatecubitCubit() : super(DatecubitInitial());

//   Future<void> getdate(String date) async {
//     print(date);
//   }

//   Future<DateTime> showDatePicker({
//     required context,
//     required DateTime initialDate,
//     required DateTime firstDate,
//     required DateTime lastDate,
//   }) async {
//     DateTime? pickedDate = await showDatePicker(
//       // context: context,
//       // initialDate: DateTime.now(),
//       // firstDate: DateTime(2000),
//       // lastDate: DateTime(2101),
//     );
//     if (pickedDate != null) {
//       String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
//     }
//   }
// }
