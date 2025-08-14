import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AddNewShpemt extends StatelessWidget {
  AddNewShpemt({super.key});

  final TextEditingController shipmentNoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: const Text('ADD SHIPMENT'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<ManageCubit, ApiState>(
          listener: (context, state) {
            if (state.addNewShipment != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Shipment successfully sent")),
              );
            } else if (state.addNewShipmentError != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.addNewShipmentError!)),
              );
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: shipmentNoController,
                  decoration: InputDecoration(
                    labelText: 'Enter Shipment No...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: mheight * 0.1),
                InkWell(
                  onTap: state.isLoadingAddNewShipment
                      ? null
                      : () {
                          final shipmentNo = shipmentNoController.text.trim();
                          if (shipmentNo.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Shipment No required"),
                              ),
                            );
                            return;
                          }

                          final now = DateTime.now()
                              .toIso8601String()
                              .substring(0, 10);
                          context.read<ManageCubit>().addNewShipmentCubit(
                            shipmentNo,
                            now, // sending today's date
                          );
                        },
                  child: Container(
                    height: mheight * 0.07,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: state.isLoadingAddNewShipment
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              state.addNewShipment?.message ?? 'ADD',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
