import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class SpecificVendorShipmentCostPrice extends StatefulWidget {
  final String? vendorid;
  final String? vendorname;
  final String? shipmentid;
  const SpecificVendorShipmentCostPrice({
    super.key,
    this.vendorid,
    this.vendorname,
    this.shipmentid,
  });

  @override
  State<SpecificVendorShipmentCostPrice> createState() =>
      _SpecificVendorShipmentCostPriceState();
}

class _SpecificVendorShipmentCostPriceState
    extends State<SpecificVendorShipmentCostPrice> {
  final Map<int, TextEditingController> costControllers = {};
  final Map<int, TextEditingController> quantityControllers = {};

  @override
  void initState() {
    super.initState();
    context.read<ManageCubit>().adminViewSpecificVendorCostPriceCubit();
  }

  @override
  void dispose() {
    for (var controller in costControllers.values) {
      controller.dispose();
    }
    for (var controller in quantityControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> submitAll(BuildContext context, ApiState state) async {
    final cubit = context.read<ManageCubit>();
    final items = state.specificVendorCostPrice?.data ?? [];

    int submittedCount = 0;

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final cost = costControllers[i]?.text.trim() ?? '';
      final quantity = quantityControllers[i]?.text.trim() ?? '';

      // ✅ Skip item agar cost ya quantity empty ho
      if (cost.isEmpty || quantity.isEmpty) {
        continue;
      }

      await cubit.addNewShipmentDetCubit(
        item.fruitandvegName ?? '',
        cost,
        quantity,
        item.fruitvegId?.toString() ?? '',
        widget.vendorid ?? '',
        widget.shipmentid ?? '',
      );

      submittedCount++;
    }

    // ✅ Result Message
    if (submittedCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kisi bhi item ka data complete nahi tha.'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$submittedCount item(s) submit ho gaye')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Fruit Cost'), centerTitle: true),
      body: BlocBuilder<ManageCubit, ApiState>(
        builder: (context, state) {
          if (state.isLoadingSpecificVendorCostPrice) {
            return const Center(child: CircularProgressIndicator());
          }

          final dataList = state.specificVendorCostPrice?.data;

          if (dataList == null || dataList.isEmpty) {
            return const Center(child: Text("No data found."));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: dataList.length,
                  itemBuilder: (context, index) {
                    final item = dataList[index];

                    // Controllers init
                    costControllers.putIfAbsent(
                      index,
                      () => TextEditingController(
                        text: item.fruitvegCostprice ?? '',
                      ),
                    );
                    quantityControllers.putIfAbsent(
                      index,
                      () => TextEditingController(),
                    );

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Vendor: ${item.vendorName ?? 'Unknown'}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("Fruit: ${item.fruitandvegName ?? 'N/A'}"),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: costControllers[index],
                              decoration: const InputDecoration(
                                labelText: 'Cost Price',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: quantityControllers[index],
                              decoration: const InputDecoration(
                                labelText: 'Quantity',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ✅ Submit Button
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: ElevatedButton(
                  onPressed: state.isLoadingAdminAddShipmentDet
                      ? null
                      : () => submitAll(context, state),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                  child: state.isLoadingAdminAddShipmentDet
                      ? const CircularProgressIndicator()
                      : const Text("Submit All"),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
