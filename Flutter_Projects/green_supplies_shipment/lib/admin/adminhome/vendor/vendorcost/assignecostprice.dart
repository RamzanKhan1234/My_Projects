import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AssingeVendorFruitCostPriceS extends StatelessWidget {
  final String? vendorName;
  final String? vendorId;
  final String? fruitName;
  final String? fruitId;
  AssingeVendorFruitCostPriceS({
    super.key,
    this.vendorName,
    this.vendorId,
    this.fruitName,
    this.fruitId,
  });

  final TextEditingController costPriceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Assign Cost Price")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            BlocConsumer<ManageCubit, ApiState>(
              listener: (context, state) {
                if (state.assigneVendorFruitCostPrice != null) {
                  final msg =
                      state.assigneVendorFruitCostPrice!.message ?? "Success";
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(msg)));
                }
                if (state.assigneVendorFruitCostPriceError != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.assigneVendorFruitCostPriceError!),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Vendor: $vendorName (ID: $vendorId)"),
                    Text("Fruit: $fruitName (ID: $fruitId)"),
                    const SizedBox(height: 20),
                    TextField(
                      controller: costPriceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Enter Cost Price",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: state.isLoadingAssigneVendorFruitCostPrice
                          ? null
                          : () {
                              final cost = costPriceController.text.trim();
                              if (cost.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please enter cost price"),
                                  ),
                                );
                                return;
                              }

                              context
                                  .read<ManageCubit>()
                                  .assigneVendorFruitCostPriceCubit(
                                    vendorName!,
                                    fruitName!,
                                    cost,
                                    fruitId!,
                                    vendorId!,
                                  );
                            },
                      child: state.isLoadingAssigneVendorFruitCostPrice
                          ? const CircularProgressIndicator()
                          : Text(
                              state.assigneVendorFruitCostPrice?.message ??
                                  "Submit Cost Price",
                            ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
