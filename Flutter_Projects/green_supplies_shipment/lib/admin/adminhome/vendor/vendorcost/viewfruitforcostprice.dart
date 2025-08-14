import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/vendor/vendorcost/assignecostprice.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminViewAllFruitsCostPrice extends StatelessWidget {
  final String? vendorname;
  final String? vendorId;

  const AdminViewAllFruitsCostPrice({
    super.key,
    this.vendorname,
    this.vendorId,
  });

  @override
  Widget build(BuildContext context) {
    print('this is vendor name and id $vendorname $vendorId ');
    return Scaffold(
      appBar: AppBar(title: Text('ALL VEGETABLES')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(vendorname.toString()),
            Text(vendorId.toString()),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<ManageCubit>().viewVegetableListCubit();
                  },
                  child: Text("Load Vegetable List"),
                ),
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.7,
              child: Expanded(
                child: BlocBuilder<ManageCubit, ApiState>(
                  builder: (context, state) {
                    if (state.isLoadingAdminViewFruits) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state.adminViewFruitsError != null) {
                      return Center(
                        child: Text(
                          "Error: ${state.adminViewFruitsError}",
                          style: TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (state.adminViewFruits?.vegetableList == null ||
                        state.adminViewFruits!.vegetableList!.isEmpty) {
                      return Center(child: Text("No vegetables found."));
                    } else {
                      final list = state.adminViewFruits!.vegetableList!;
                      return ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final item = list[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                            child: ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AssingeVendorFruitCostPriceS(
                                          vendorName: vendorname,
                                          vendorId: vendorId,
                                          fruitName: item.fruitvegName,
                                          fruitId: item.id.toString(),
                                        ),
                                  ),
                                );
                              },
                              title: Text(item.fruitvegName ?? "No Name"),
                              subtitle: Text("ID: ${item.id}"),
                              trailing: Text(
                                item.createdAt?.substring(0, 10) ?? '',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
