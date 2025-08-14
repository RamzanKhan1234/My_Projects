import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AddFruits extends StatelessWidget {
  AddFruits({super.key});

  final TextEditingController fruitController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Vegetable")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: fruitController,
              decoration: const InputDecoration(
                labelText: 'Enter Fruit/Vegetable Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            BlocBuilder<ManageCubit, ApiState>(
              builder: (context, state) {
                if (state.isLoadingAdminAddVegetables) {
                  return const CircularProgressIndicator();
                } else if (state.adminAddVegetables?.message ==
                    'Data saved successfully!') {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green, size: 28),
                      SizedBox(width: 10),
                      Text(
                        "Successfully sent!",
                        style: TextStyle(color: Colors.green, fontSize: 16),
                      ),
                    ],
                  );
                } else if (state.adminAddVegetablesError != null) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, color: Colors.red, size: 28),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          state.adminAddVegetablesError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  );
                }

                return ElevatedButton(
                  onPressed: () {
                    final name = fruitController.text.trim();
                    if (name.isNotEmpty) {
                      context.read<ManageCubit>().addVegetableCubit(name);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please enter a fruit/vegetable name"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: const Text("Send"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
