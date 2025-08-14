import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminAddNewUser extends StatefulWidget {
  const AdminAddNewUser({super.key});

  @override
  State<AdminAddNewUser> createState() => _AdminAddNewUserState();
}

class _AdminAddNewUserState extends State<AdminAddNewUser> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.of(context).size.height * 1;
    final mwidth = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      appBar: AppBar(title: const Text("Register Customer")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ManageCubit, ApiState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 20),
                state.isLoadingRegisterCustomer
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final name = nameController.text.trim();
                            final email = emailController.text.trim();
                            final password = passwordController.text.trim();

                            if (name.isNotEmpty &&
                                email.isNotEmpty &&
                                password.isNotEmpty) {
                              context.read<ManageCubit>().registerCustomerCubit(
                                name,
                                email,
                                password,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please fill all fields"),
                                ),
                              );
                            }
                          },
                          child: const Text("Register"),
                        ),
                      ),
                const SizedBox(height: 20),
                if (state.registerCustomerM != null)
                  Text(
                    "✅ ${state.registerCustomerM!.message}",
                    style: const TextStyle(color: Colors.green),
                  ),
                if (state.addNewShipmentError != null)
                  Text(
                    "❌ ${state.addNewShipmentError}",
                    style: const TextStyle(color: Colors.red),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
