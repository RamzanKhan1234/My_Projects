import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/documentvarification/documentvarification_cubit.dart';

class RadioButtonChecks extends StatefulWidget {
  const RadioButtonChecks({super.key});

  @override
  State<RadioButtonChecks> createState() => _RadioButtonChecksState();
}

class _RadioButtonChecksState extends State<RadioButtonChecks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radio Button Example'),
      ),
      body: Center(
        child:
            BlocBuilder<DocumentvarificationCubit, DocumentvarificationState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Radio(
                  value: RadioButtonOption.option1,
                  groupValue: state,
                  onChanged: (option) {
                    context
                        .read<DocumentvarificationCubit>()
                        .selectOption(option as RadioButtonOption);
                  },
                  activeColor: Colors.blue,
                ),
                const Text('Option 1'),
                Radio(
                  value: RadioButtonOption.option2,
                  groupValue: state,
                  onChanged: (option) {
                    context
                        .read<DocumentvarificationCubit>()
                        .selectOption(option as RadioButtonOption);
                  },
                  activeColor: Colors.blue,
                ),
                const Text('Option 2'),
              ],
            );
          },
        ),
      ),
    );
  }
}
