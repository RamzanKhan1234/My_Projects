import 'package:flutter/material.dart';
import 'package:green_supplies_shipment/admin/adminhome/adminuser/adduser.dart';
import 'package:green_supplies_shipment/admin/adminhome/adminuser/adminuser.dart';
import 'package:green_supplies_shipment/admin/adminhome/fruits/viewfruits.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipment.dart';
import 'package:green_supplies_shipment/admin/adminhome/vendor/allvendors.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.of(context).size.height * 1;
    final mwidth = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'HOME SCREEN', //
        ),
        centerTitle: true, //
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AdminViewFruits(), //
                      ),
                    );
                  },
                  child: Container(
                    height: mheight * 0.25,
                    width: mwidth * 0.45,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'ADD FRUITS',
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
                  width: 10, //
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AdminViewAllVendorS()),
                    );
                  },
                  child: Container(
                    height: mheight * 0.25,
                    width: mwidth * 0.45,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'VENDOR FRUIT',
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
            SizedBox(
              height: 10, //
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AdminUserS(), //
                      ),
                    );
                  },
                  child: Container(
                    height: mheight * 0.25,
                    width: mwidth * 0.45,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'ADD USER',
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
                  width: 10, //
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Shipments()),
                    );
                  },
                  child: Container(
                    height: mheight * 0.25,
                    width: mwidth * 0.45,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'SHIPMENTS',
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
            SizedBox(
              height: 10, //
            ),
            Row(
              children: [
                Container(
                  height: mheight * 0.25,
                  width: mwidth * 0.45,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'BALANCE',
                      style: TextStyle(
                        color: Colors.black, //
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10, //
                ),
                Container(
                  height: mheight * 0.25,
                  width: mwidth * 0.45,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'SETTINGS',
                      style: TextStyle(
                        color: Colors.black, //
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
