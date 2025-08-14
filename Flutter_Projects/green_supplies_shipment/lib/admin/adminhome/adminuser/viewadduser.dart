import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminViewCustomerS extends StatefulWidget {
  const AdminViewCustomerS({super.key});

  @override
  State<AdminViewCustomerS> createState() => _AdminViewCustomerSState();
}

class _AdminViewCustomerSState extends State<AdminViewCustomerS> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ManageCubit>().viewRegisterCustomerCubit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registered Customers')),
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
                  subtitle: Text(customer.email ?? "No Email"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
