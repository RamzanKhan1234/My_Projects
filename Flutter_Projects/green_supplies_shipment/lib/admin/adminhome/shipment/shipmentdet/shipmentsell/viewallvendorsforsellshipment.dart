import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';
import 'package:green_supplies_shipment/apimodel/sellshipment/sellshipment.dart';

class SellShipmentTestScreen extends StatelessWidget {
  const SellShipmentTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sell Shipment")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<ManageCubit, ApiState>(
          listener: (context, state) {
            if (state.sellShipmentM != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Shipment sold successfully!")),
              );
            }

            if (state.sellShipmentError != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: ${state.sellShipmentError}")),
              );
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                ElevatedButton(
                  onPressed: state.isLoadingSellShipmentM
                      ? null
                      : () {
                          final items = [
                            Items(
                              fruitandvegName: "Apples",
                              costPrice: '50',
                              sellPrice: '30',
                              itemQuantity: '12',
                              fruitId: "1",
                              vendorId: "2",
                              shipmentId: "3",
                            ),
                          ];

                          context.read<ManageCubit>().sellShipmentCubit(
                            date: DateTime.now().toString(),
                            customerId: "cust_001",
                            customerName: "John Doe",
                            items: items,
                          );
                        },
                  child: state.isLoadingSellShipmentM
                      ? const CircularProgressIndicator()
                      : const Text("Submit Sell Shipment"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
// // import 'package:green_supplies_shipment/cubit/manage_state.dart';

// // class ViewVedorsforSellShipment extends StatefulWidget {
// //   const ViewVedorsforSellShipment({super.key});

// //   @override
// //   State<ViewVedorsforSellShipment> createState() => _ViewVedorsforSellShipmentState();
// // }

// // class _ViewVedorsforSellShipmentState extends State<ViewVedorsforSellShipment> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("All Vendors")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           children: [
// //             const SizedBox(height: 20),
// //             Expanded(
// //               child: BlocBuilder<ManageCubit, ApiState>(
// //                 builder: (context, state) {
// //                   if (state.isLoadingAdminViewVendor) {
// //                     return const Center(child: CircularProgressIndicator());
// //                   }

// //                   if (state.adminViewVendorError != null) {
// //                     return Center(
// //                       child: Text("Error: ${state.adminViewVendorError}"),
// //                     );
// //                   }

// //                   final vendors = state.adminViewVendorM?.data ?? [];

// //                   if (vendors.isEmpty) {
// //                     print(
// //                       'hellos ${state.adminViewVendorM?.message.toString()}',
// //                     );
// //                     return const Center(child: Text("No vendors found."));
// //                   }

// //                   return ListView.builder(
// //                     itemCount: vendors.length,
// //                     itemBuilder: (context, index) {
// //                       final vendor = vendors[index];
// //                       return Card(
// //                         margin: const EdgeInsets.symmetric(vertical: 8),
// //                         child: ListTile(
// //                           onTap: () {
// //                             // Navigator.push(
// //                             //   context,
// //                             //   MaterialPageRoute(
// //                             //     builder: (_) => SpecificVendorShipmentCostPrice(
// //                             //       vendorname: vendor.verdorName.toString(),
// //                             //       vendorid: vendor.id.toString(),
// //                             //       shipmentid: widget.,
// //                             //     ),
// //                             //   ),
// //                             // );
// //                           },
// //                           title: Text(vendor.verdorName ?? 'No Name'),
// //                           subtitle: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text("ID: ${vendor.id}"),
// //                               Text("Created: ${vendor.createdAt}"),
// //                             ],
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                   );
// //                 },
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
