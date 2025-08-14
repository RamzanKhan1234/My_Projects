import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/fruits/addfriuts.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminViewFruits extends StatelessWidget {
  const AdminViewFruits({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ALL VEGETABLES')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<ManageCubit>().viewVegetableListCubit();
                  },
                  child: Text("Load Vegetable List"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AddFruits()),
                    );
                  },
                  child: Text("Add Vegetable"),
                ),
              ],
            ),
            SizedBox(height: 16),

            /// BlocBuilder will rebuild based on state
            Expanded(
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
          ],
        ),
      ),
    );
  }
}
