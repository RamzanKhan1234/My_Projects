import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/shipmentdet.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminViewShipment extends StatefulWidget {
  const AdminViewShipment({super.key});

  @override
  State<AdminViewShipment> createState() => _AdminViewShipmentState();
}

class _AdminViewShipmentState extends State<AdminViewShipment> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().viewAllShipmentCubit();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(title: const Text("All Shipments"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<ManageCubit>().viewAllShipmentCubit();
              },
              child: const Text("Load Shipments"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<ManageCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingViewAllShipment) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.viewAllShipmentError != null) {
                    return Center(
                      child: Text("Error: ${state.viewAllShipmentError}"),
                    );
                  }
                  final shipments = state.viewAllShipment?.data ?? [];
                  if (shipments.isEmpty) {
                    return const Center(child: Text("No shipments found."));
                  }
                  return ListView.builder(
                    itemCount: shipments.length,
                    itemBuilder: (context, index) {
                      final shipment = shipments[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SHIPMENTDETAILS(
                                  sipmentid: shipment.id.toString(),
                                ),
                              ),
                            );
                          },
                          title: Text("AWS: ${shipment.awsNumber ?? 'N/A'}"),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("ID: ${shipment.id}"),
                              Text("Date: ${shipment.date}"),
                              Text("Created At: ${shipment.createdAt}"),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
