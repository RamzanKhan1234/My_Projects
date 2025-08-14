import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/costprice/costprice.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/expense/addepense.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/shipmentsell/mainsellshipment.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/stock/shipmentstock.dart';
import 'package:green_supplies_shipment/cubit/manage_cubit.dart';

class SHIPMENTDETAILS extends StatelessWidget {
  final String? sipmentid;
  const SHIPMENTDETAILS({super.key, this.sipmentid});

  @override
  Widget build(BuildContext context) {
    print(sipmentid);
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
                        builder: (_) => CostPriceMangeS(shipmentid: sipmentid),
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
                        'COST PRICE',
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
                      MaterialPageRoute(
                        builder: (_) =>
                            MainSellShipmentS(shipmentid: sipmentid), //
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
                        'SELLING',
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
                        builder: (_) => ShipmentStockS(shipmentId: sipmentid),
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
                        'STOCK',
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
                Container(
                  height: mheight * 0.25,
                  width: mwidth * 0.45,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'DAMAGE',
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
                        builder: (_) => ShipmentExpenseScreen(
                          shipmentid: sipmentid.toString(),
                        ),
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
                        'EXPENSE',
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
                Container(
                  height: mheight * 0.25,
                  width: mwidth * 0.45,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'PROFIT/LOSS',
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
