import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class VendorCostPriceInShipment extends StatefulWidget {
  final String? shipmentid;
  final String? vendorid;
  const VendorCostPriceInShipment({super.key, this.shipmentid, this.vendorid});

  @override
  State<VendorCostPriceInShipment> createState() =>
      _VendorCostPriceInShipmentState();
}

class _VendorCostPriceInShipmentState extends State<VendorCostPriceInShipment> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().vendorShipmentItemCubit(
      widget.shipmentid.toString(),
      widget.vendorid.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    print(widget.shipmentid.toString());
    print(widget.vendorid.toString());
    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Shipment Items')),
      body: BlocBuilder<ManageCubit, ApiState>(
        // ✅ Replace with your cubit and state class
        builder: (context, state) {
          if (state.isLoadingVendorShipmentItem) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.vendorShipmentItemError != null) {
            return Center(
              child: Text('Error: ${state.vendorShipmentItemError}'),
            );
          }

          final items = state.vendorShipmentItemM?.data;

          if (items == null || items.isEmpty) {
            return const Center(child: Text('No items found.'));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text(item.fruitandvegName ?? 'Unknown Item'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Quantity: ${item.itemQuantity}'),
                      Text('Price: ${item.costPrice}'),
                      Text('Fruit ID: ${item.fruitId}'),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Vendor ID: ${item.vendorId}'),
                      Text('Shipment ID: ${item.shipmentId}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
