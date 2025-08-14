import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/costprice/viewcostvendorshipment.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ViewAllShipment extends StatefulWidget {
  final String? shipmentid;
  const ViewAllShipment({super.key, this.shipmentid});

  @override
  State<ViewAllShipment> createState() => _ViewAllShipmentState();
}

class _ViewAllShipmentState extends State<ViewAllShipment> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().vendorsShipmentDetCostCubit(
      widget.shipmentid.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendors in Shipment")),
      body: BlocBuilder<ManageCubit, ApiState>(
        builder: (context, state) {
          if (state.isLoadingVendorsNameViewShipmentCost) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.vendorsNameViewShipmentCostError != null) {
            return Center(
              child: Text("Error: ${state.vendorsNameViewShipmentCostError}"),
            );
          }

          final vendorList = state.vendorsNameViewShipmentCostM?.data;

          if (vendorList == null || vendorList.isEmpty) {
            return const Center(child: Text("No vendors found."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: vendorList.length,
            itemBuilder: (context, index) {
              final vendor = vendorList[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VendorCostPriceInShipment(
                          shipmentid: widget.shipmentid,
                          vendorid: vendor.vendorId.toString(),
                        ),
                      ),
                    );
                  },
                  leading: const Icon(Icons.person),
                  title: Text(vendor.verdorName ?? 'No Name'),
                  subtitle: Text("ID: ${vendor.vendorId}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
