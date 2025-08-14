import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ShipmentStockS extends StatefulWidget {
  final String? shipmentId;
  const ShipmentStockS({super.key, this.shipmentId});

  @override
  State<ShipmentStockS> createState() => _ShipmentStockSState();
}

class _ShipmentStockSState extends State<ShipmentStockS> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().viewStockCubit(widget.shipmentId.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shipment Stock (${widget.shipmentId})")),
      body: BlocBuilder<ManageCubit, ApiState>(
        builder: (context, state) {
          if (state.isLoadingStockDet) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.stockDetError != null) {
            return Center(
              child: Text(
                state.stockDetError!,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state.stockDetM == null ||
              state.stockDetM!.stock == null ||
              state.stockDetM!.stock!.isEmpty) {
            return const Center(child: Text("No stock data found."));
          }

          final stockList = state.stockDetM!.stock!;

          return ListView.builder(
            itemCount: stockList.length,
            itemBuilder: (context, index) {
              final item = stockList[index];
              final isExcess = (item.excessQuantity ?? 0) > 0;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  title: Text(
                    "${item.fruitandvegName} (Vendor: ${item.vendorId})",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Quantity: ${item.totalQuantity}"),
                      Text("Sold Quantity: ${item.soldQuantity}"),
                      Text("Remaining Stock: ${item.remainingStock}"),
                      if (isExcess)
                        Text(
                          "Excess Quantity: ${item.excessQuantity}",
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
