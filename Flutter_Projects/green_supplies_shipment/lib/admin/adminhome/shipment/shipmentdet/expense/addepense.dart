import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ShipmentExpenseScreen extends StatefulWidget {
  final String? shipmentid;
  const ShipmentExpenseScreen({super.key, this.shipmentid});

  @override
  State<ShipmentExpenseScreen> createState() => _ShipmentExpenseScreenState();
}

class _ShipmentExpenseScreenState extends State<ShipmentExpenseScreen> {
  // final shipmentIdController = TextEditingController();
  final expenseTypeController = TextEditingController();
  final expenseAmountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    print('this is shipmentid ${widget.shipmentid}');
    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<ManageCubit, ApiState>(
          listener: (context, state) {
            if (state.addExpenseError != null) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.addExpenseError!)));
            } else if (state.addExpenseM != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Expense Added Successfully")),
              );
              expenseTypeController.clear();
              expenseAmountController.clear();
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 10),
                TextField(
                  controller: expenseTypeController,
                  decoration: const InputDecoration(
                    labelText: "Expense Type",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: expenseAmountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Expense Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                state.isLoadingAddExpense
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () {
                          if (widget.shipmentid == null ||
                              widget.shipmentid!.isEmpty ||
                              expenseTypeController.text.isEmpty ||
                              expenseAmountController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("All fields are required"),
                              ),
                            );
                            return;
                          }

                          context.read<ManageCubit>().addExpenseCubit(
                            widget.shipmentid!,
                            expenseTypeController.text.trim(),
                            expenseAmountController.text.trim(),
                          );
                        },
                        child: const Text("Submit Expense"),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
