import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/shipmentsell/viewallvendorsforsellshipment.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/shipmentsell/sellshipments.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class SelectPersonForSell extends StatefulWidget {
  final String? shipmentid;
  const SelectPersonForSell({super.key, this.shipmentid});

  @override
  State<SelectPersonForSell> createState() => _SelectPersonForSellState();
}

class _SelectPersonForSellState extends State<SelectPersonForSell> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().viewRegisterCustomerCubit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Customer')),
      body: BlocBuilder<ManageCubit, ApiState>(
        builder: (context, state) {
          if (state.isLoadingViewRegisterCustomer) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.viewRegisterCustomerError != null) {
            return Center(
              child: Text('Error: ${state.viewRegisterCustomerError}'),
            );
          }
          final customers = state.viewRegisterCustomerM?.data;
          if (customers == null || customers.isEmpty) {
            return const Center(child: Text("No customers found."));
          }

          return ListView.builder(
            itemCount: customers.length,
            itemBuilder: (context, index) {
              final customer = customers[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(customer.name ?? "No Name"),
                  onTap: () {
                    // ✅ Navigate with ID and Name
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ViewSumItemForSell(
                          customerid: customer.id.toString(),
                          customername: customer.name ?? "",
                          shipmentId: widget.shipmentid.toString(),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
