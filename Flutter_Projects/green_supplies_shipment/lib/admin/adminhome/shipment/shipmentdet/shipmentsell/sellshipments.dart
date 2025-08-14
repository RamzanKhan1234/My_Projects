import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/apimodel/sellshipment/sellshipment.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ViewSumItemForSell extends StatefulWidget {
  final String? customerid;
  final String? customername;
  final String? shipmentId;
  const ViewSumItemForSell({
    super.key,
    this.shipmentId,
    this.customerid,
    this.customername,
  });

  @override
  State<ViewSumItemForSell> createState() => _ViewSumItemForSellState();
}

class _ViewSumItemForSellState extends State<ViewSumItemForSell> {
  final List<TextEditingController> _quantityControllers = [];
  final List<TextEditingController> _sellingPriceControllers = [];

  @override
  void initState() {
    super.initState();
    context.read<ManageCubit>().viewSumItemForSellCubit(
      widget.shipmentId.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // context.read<Maga>().fetchItems(shipmentId);
    return Scaffold(
      appBar: AppBar(title: const Text('View Items for Shipment')),
      body: BlocConsumer<ManageCubit, ApiState>(
        listener: (context, state) {
          if (state.sellShipmentM != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Shipment sell ho gaya successfully!"),
              ),
            );
          }

          if (state.sellShipmentError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: ${state.sellShipmentError}")),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoadingViewSumItemForSellM) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.viewSumItemForSellError != null) {
            return Center(
              child: Text(
                'Error: ${state.viewSumItemForSellError}',
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }

          final items = state.viewSumItemForSellM?.itemssumforsell;

          if (items == null || items.isEmpty) {
            return const Center(child: Text('Koi item nahi mila.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ...List.generate(items.length, (index) {
                  final item = items[index];

                  // Initialize controllers
                  if (_quantityControllers.length <= index) {
                    _quantityControllers.add(TextEditingController());
                  }
                  if (_sellingPriceControllers.length <= index) {
                    _sellingPriceControllers.add(TextEditingController());
                  }

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.fruitandvegName ?? 'No Name',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Available Quantity: ${item.totalQuantity ?? 0}',
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _quantityControllers[index],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Sell Quantity',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _sellingPriceControllers[index],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Selling Price',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: state.isLoadingSellShipmentM
                      ? null
                      : () {
                          final List<Items> itemsToSell = [];

                          for (int i = 0; i < items.length; i++) {
                            final quantity = _quantityControllers[i].text
                                .trim();
                            final price = _sellingPriceControllers[i].text
                                .trim();

                            if (quantity.isNotEmpty && price.isNotEmpty) {
                              itemsToSell.add(
                                Items(
                                  fruitandvegName: items[i].fruitandvegName
                                      .toString(),
                                  costPrice: items[i].costPrice.toString(),
                                  sellPrice: price.toString(),
                                  itemQuantity: quantity.toString(),
                                  fruitId: items[i].fruitId.toString(),
                                  vendorId: items[i].vendorId.toString(),
                                  shipmentId: widget.shipmentId.toString(),
                                ),
                              );
                            }
                          }

                          if (itemsToSell.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Koi item select nahi kiya"),
                              ),
                            );
                            return;
                          }

                          // API call
                          context.read<ManageCubit>().sellShipmentCubit(
                            date: DateTime.now().toString(),
                            customerId: widget.customerid.toString(),
                            customerName: widget.customername.toString(),
                            items: itemsToSell.toList(),
                          );
                        },
                  child: state.isLoadingSellShipmentM
                      ? const CircularProgressIndicator()
                      : const Text('Submit Sell Shipment'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
