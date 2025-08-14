import 'package:flutter/material.dart';

class ShipmentAddSuccessfully extends StatelessWidget {
  const ShipmentAddSuccessfully({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue, //
              ),
              child: Icon(
                Icons.done,
                color: Colors.white, //
                size: 150,
              ),
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.12, //
          ),
          Text(
            'SUCCESSFULY ADD', //
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ],
      ),
    );
  }
}
