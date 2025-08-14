import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/vendor/adminaddvendor.dart';
import 'package:green_supplies_shipment/admin/adminhome/vendor/vendorcost/viewfruitforcostprice.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminViewAllVendorS extends StatelessWidget {
  const AdminViewAllVendorS({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Vendors")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<ManageCubit>().viewVendorCubit();
                    },
                    child: const Text("Load Vendors"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AdminAddVendor()),
                      );
                    },
                    child: const Text("Add Vendor"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<ManageCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingAdminViewVendor) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.adminViewVendorError != null) {
                    return Center(
                      child: Text("Error: ${state.adminViewVendorError}"),
                    );
                  }

                  final vendors = state.adminViewVendorM?.data ?? [];

                  if (vendors.isEmpty) {
                    print(
                      'hellos ${state.adminViewVendorM?.message.toString()}',
                    );
                    return const Center(child: Text("No vendors found."));
                  }

                  return ListView.builder(
                    itemCount: vendors.length,
                    itemBuilder: (context, index) {
                      final vendor = vendors[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AdminViewAllFruitsCostPrice(
                                  vendorname: vendor.verdorName.toString(),
                                  vendorId: vendor.id.toString(),
                                ),
                              ),
                            );
                          },
                          title: Text(vendor.verdorName ?? 'No Name'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("ID: ${vendor.id}"),
                              Text("Created: ${vendor.createdAt}"),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
