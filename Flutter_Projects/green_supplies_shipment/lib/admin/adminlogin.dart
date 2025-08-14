import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/homescreen.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  TextEditingController emailc = TextEditingController();
  TextEditingController passwordc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: Text('ADMIN LOGIN'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  mheight - kToolbarHeight - MediaQuery.of(context).padding.top,
            ),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: emailc,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: passwordc,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 32),
                  BlocConsumer<ManageCubit, ApiState>(
                    listener: (context, state) {
                      // Navigate only if login is successful
                      if (state.adminLoginData?.message ==
                          'Login successful.') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => Homescreen()),
                        );
                      } else if (state.adminLoginError != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.adminLoginError!),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state.isLoadingAdminLogin) {
                        return CircularProgressIndicator();
                      }

                      return ElevatedButton(
                        onPressed: () {
                          validateAndLogin(context.read<ManageCubit>());
                        },
                        child: Text('LOGIN'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void validateAndLogin(ManageCubit cubit) {
    final email = emailc.text.trim();
    final password = passwordc.text.trim();

    final scaffoldMessenger = ScaffoldMessenger.of(context);

    if (email.isEmpty || password.isEmpty) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text("Please fill in the email and password"),
          backgroundColor: Colors.red,
        ),
      );
    } else if (!EmailValidator.validate(email)) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text("Please enter a valid email"),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      cubit.adminLogin(email, password);
    }
  }
}
