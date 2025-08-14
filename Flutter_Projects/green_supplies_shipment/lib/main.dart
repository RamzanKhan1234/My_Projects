import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/homescreen.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/shipmentsell/viewallvendorsforsellshipment.dart';
import 'package:green_supplies_shipment/apirepository.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ManageCubit(Apirepository())),
      ],
      child: MaterialApp(home: Homescreen()),
    );
  }
}
