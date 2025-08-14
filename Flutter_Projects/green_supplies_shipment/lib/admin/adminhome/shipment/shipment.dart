import 'package:flutter/material.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/newshipment.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/viewshipment.dart';

class Shipments extends StatelessWidget {
  const Shipments({super.key});

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.of(context).size.height * 1;
    final mwidth = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SHIPMENT', //
        ),
        centerTitle: true, //
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AddNewShpemt()),
                );
              },
              child: Container(
                height: mheight * 0.3,
                width: mwidth * double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'ADD NEW SHIPMENT',
                    style: TextStyle(
                      color: Colors.black, //
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20, //
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminViewShipment(), //
                  ),
                );
              },
              child: Container(
                height: mheight * 0.3,
                width: mwidth * double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'VIEW ALL SHIPMENTS',
                    style: TextStyle(
                      color: Colors.black, //
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
