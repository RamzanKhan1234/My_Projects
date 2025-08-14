import 'package:flutter/material.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/costprice/addcostprice.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/costprice/allvendorsassignecostprice.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/shipmentdet/costprice/viewcostpricevendorname.dart';

class CostPriceMangeS extends StatelessWidget {
  final String? shipmentid;
  const CostPriceMangeS({super.key, this.shipmentid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cost Price Manager"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔵 Add Cost Price Box
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AllVendorsAssigneCostPrice(shipmentid: shipmentid),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue),
                ),
                child: const Text(
                  "Add Cost Price",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // 🟢 View Cost Price Box
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ViewAllShipment(shipmentid: shipmentid),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green),
                ),
                child: const Text(
                  "View Cost Price",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
