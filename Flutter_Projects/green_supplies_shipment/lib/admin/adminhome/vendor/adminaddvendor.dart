import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminAddVendor extends StatefulWidget {
  const AdminAddVendor({super.key});

  @override
  State<AdminAddVendor> createState() => _AdminAddVendorState();
}

class _AdminAddVendorState extends State<AdminAddVendor> {
  final TextEditingController vendorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Vendor")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: vendorController,
              decoration: const InputDecoration(
                labelText: 'Enter Vendor Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            BlocBuilder<ManageCubit, ApiState>(
              builder: (context, state) {
                if (state.isLoadingAdminAddVendor) {
                  return const CircularProgressIndicator();
                } else if (state.adminAddVendor?.message ==
                    'Data saved successfully!') {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 10),
                      Text(
                        'Vendor added!',
                        style: TextStyle(color: Colors.green),
                      ),
                    ],
                  );
                } else if (state.adminAddVendorError != null) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, color: Colors.red),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          state.adminAddVendorError!,
                          style: const TextStyle(color: Colors.red),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  );
                }

                return ElevatedButton(
                  onPressed: () {
                    final vendorName = vendorController.text.trim();
                    if (vendorName.isNotEmpty) {
                      context.read<ManageCubit>().addVendorCubit(vendorName);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a vendor name'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: const Text('Add Vendor'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
