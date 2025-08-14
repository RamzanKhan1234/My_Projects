import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ShipmentSelling extends StatefulWidget {
  final String? shipmentid;
  const ShipmentSelling({super.key, this.shipmentid});

  @override
  State<ShipmentSelling> createState() => _ShipmentSellingState();
}

class _ShipmentSellingState extends State<ShipmentSelling> {
  void initState() {
    super.initState();
    context.read<ManageCubit>().viewSellShipmentCubit(
      widget.shipmentid.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(title: const Text('View Sell Shipment')),
      body: BlocBuilder<ManageCubit, ApiState>(
        builder: (context, state) {
          if (state.isLoadingViewSellShipmentM) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.viewSellShipmentError != null) {
            return Center(child: Text('Error: ${state.viewSellShipmentError}'));
          }

          final data = state.viewSellShipmentM?.data;
          if (data == null || data.isEmpty) {
            return const Center(child: Text('No sell shipment data found.'));
          }

          // Group by bill_serial
          final groupedByBill = <String, List<dynamic>>{};
          for (var item in data) {
            final key = '${item.customerName}-${item.billSerial}';
            groupedByBill.putIfAbsent(key, () => []).add(item);
          }

          return ListView(
            children: groupedByBill.entries.map((entry) {
              final items = entry.value;
              final name = items.first.customerName ?? "Customer";
              final bill = items.first.billSerial ?? "Unknown";

              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$name (Bill: $bill)",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Heading Row
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 6.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                'Fruit',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'Price',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'Qty',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'Total',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Divider(),

                      // 🔵 Items List
                      ...items.map((item) {
                        final price = int.tryParse(item.sellPrice ?? '0') ?? 0;
                        final qty = int.tryParse(item.itemQuantity ?? '0') ?? 0;
                        final total = price * qty;

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(item.fruitandvegName ?? 'N/A'),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(item.sellPrice ?? '0'),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(item.itemQuantity ?? '0'),
                              ),
                              Expanded(flex: 2, child: Text(total.toString())),
                            ],
                          ),
                        );
                      }).toList(),

                      const Divider(),

                      // ✅ Grand Total
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Text(
                              "Total: ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              items
                                  .map(
                                    (e) =>
                                        (int.tryParse(e.sellPrice ?? '0') ??
                                            0) *
                                        (int.tryParse(e.itemQuantity ?? '0') ??
                                            0),
                                  )
                                  .reduce((a, b) => a + b)
                                  .toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}


// void clearNavigationFlag(String screenKey) {
//     final updatedFlags = {...state.navigationFlags, screenKey: false};
//     emit(state.copyWith(navigationFlags: updatedFlags));
//   }

//   void navigationvalidation(String screenval, String navval) {
//     emit(state.copyWith(
//         validationerror: screenval,
//         navigationFlags: {...state.navigationFlags, navval: true}));
//   }


//  Future<void> adminViewSubjectCubit(String? clas) async {
//     emit(state.copyWith(
//         isLoadingAdminViewSubject: true, adminViewSubjectM: null));
//     try {
//       final data = await repository.adminViewSubjectfn('$clas');
//       emit(state.copyWith(
//           isLoadingAdminViewSubject: false, adminViewSubjectM: data));
//     } catch (e) {
//       emit(state.copyWith(
//           isLoadingAdminViewSubject: false,
//           errorAdminViewSubjectM: e.toString()));
//     }
//   }