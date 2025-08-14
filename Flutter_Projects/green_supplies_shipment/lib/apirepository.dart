import 'dart:convert';
import 'package:green_supplies_shipment/apimodel/authmodel/login.dart';
import 'package:green_supplies_shipment/apimodel/customer/registercustomerm.dart';
import 'package:green_supplies_shipment/apimodel/customer/viewregistercustomerm.dart';
import 'package:green_supplies_shipment/apimodel/expense/addexpnesm.dart';
import 'package:green_supplies_shipment/apimodel/furitsmodel/addvegetables.dart';
import 'package:green_supplies_shipment/apimodel/furitsmodel/viewfruitsm.dart';
import 'package:green_supplies_shipment/apimodel/sellshipment/sellshipment.dart';
import 'package:green_supplies_shipment/apimodel/sellshipment/specificsellshipment.dart';
import 'package:green_supplies_shipment/apimodel/shipment/addnewshipment.dart';
import 'package:green_supplies_shipment/apimodel/shipment/viewallshipmentm.dart';
import 'package:green_supplies_shipment/apimodel/shipmentdet/addshipmentdetm.dart';
import 'package:green_supplies_shipment/apimodel/shipmentdet/vendornameshipmentdetcostm.dart';
import 'package:green_supplies_shipment/apimodel/shipmentdet/vendorshipmentitemcost.dart';
import 'package:green_supplies_shipment/apimodel/shipmentdet/viewsumitemforsellm.dart';
import 'package:green_supplies_shipment/apimodel/stock/stockdetm.dart';
import 'package:green_supplies_shipment/apimodel/vendorcostprice/assignevendorcostprice.dart';
import 'package:green_supplies_shipment/apimodel/vendorcostprice/viewspecifcvendorcostprice.dart';
import 'package:green_supplies_shipment/apimodel/vendormodel/addvendorm.dart';
import 'package:green_supplies_shipment/apimodel/vendormodel/allvendorm.dart';
import 'package:http/http.dart' as http;

class Apirepository {
  final preBaseUrl = "http://192.168.18.22:8000";
  late final baseUrl = "$preBaseUrl/api";

  Future<AdminLoginM> adminLoing(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"email": email, "password": password}),
    );
    print('response statuscode ${response.statusCode}');
    print('Login check ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 401) {
      var res = AdminLoginM.fromJson(jsonDecode(response.body));
      if (res.message == 'Login successful.') {}
      return AdminLoginM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to signup user');
    }
  }

  Future<AddVegetableM> addFruits(String fruits) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/furits'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"fruitveg_name": fruits}),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = AddVegetableM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AddVegetableM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to signup user');
    }
  }

  Future<VegetableListM> getVegetableList() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/furits'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return VegetableListM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<AddVendorM> addVendor(String vendorname) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/new/vendor'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"verdor_name": vendorname}),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = AddVendorM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AddVendorM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add vendor');
    }
  }

  Future<AllVendorsM> viewAllVendorFn() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/vendor'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return AllVendorsM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<AssigneVendorCostPriceM> assigneVendorFruitCostPriceFn(
    String vendorname,
    String fruitname,
    String costprice,
    String fruitid,
    String vendorid,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/vendor/furits/cost'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "vendor_name": vendorname,
        "fruitandveg_name": fruitname,
        "fruitveg_costprice": costprice,
        "fruitveg_id": fruitid,
        "vendor_id": vendorid,
      }),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = AssigneVendorCostPriceM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AssigneVendorCostPriceM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add vendor');
    }
  }

  Future<AdminViewSpecificVendorCostPriceM>
  adminViewSpecificVendorCostPriceFn() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/specific_vendor/furits/cost/1'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return AdminViewSpecificVendorCostPriceM.fromJson(
        jsonDecode(response.body),
      );
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<AssigneShipmentM> addShipmentFn(
    String shipmentNo,
    String shipmentDate,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/new/shipment'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"aws_number": shipmentNo, "date": shipmentDate}),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = AssigneShipmentM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AssigneShipmentM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add vendor');
    }
  }

  Future<AdminViewAllShipmentM> viewAllShipmentFn() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/new/shipment'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return AdminViewAllShipmentM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<AddShipmentDetM> adminAddShipmentDetFn(
    String fruitname,
    String costprice,
    String itemquantity,
    String fruitid,
    String vendorid,
    String shipmentid,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/new/shipment/det'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "fruitandveg_name": fruitname,
        "cost_price": costprice,
        "item_quantity": itemquantity,
        "fruit_id": fruitid,
        "vendor_id": vendorid,
        "shipment_id": shipmentid,
      }),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = AddShipmentDetM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AddShipmentDetM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add vendor');
    }
  }

  Future<VendorShipmentDetCostM> vendorsNameviewShipmentCostFn(
    String shipmentid,
  ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/admin/view/specific/person/name/shipment/$shipmentid',
      ),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return VendorShipmentDetCostM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<VendorShipmentItemCostM> vendorShipmentItemCostFn(
    String shipmentid,
    String vendorid,
  ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/admin/view/venders/shipment/item/cost/$vendorid/$shipmentid',
      ),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return VendorShipmentItemCostM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<SellShipmentM> sellShipmentFn({
    required String date,
    required String customerId,
    required String customerName,
    required List<Items> items,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/sell/new/shipment'), // ✅ Use API route
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "date": date,
        "customer_id": customerId,
        "customer_name": customerName,
        "items": items.map((item) => item.toJson()).toList(),
      }),
    );

    print('Response StatusCode: ${response.statusCode}');
    print('Sell Shipment Response: ${response.body}');

    if (response.statusCode == 201) {
      return SellShipmentM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to submit sell shipment');
    }
  }

  Future<ViewSpecificSellShipmentM> viewSpecificSellShipmentFn(
    String shipmentid,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/specific/$shipmentid'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return ViewSpecificSellShipmentM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<ViewSumItemForSellM> viewSumItemForSellFn(String shipmentid) async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/sum/both/shipment/item/$shipmentid'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return ViewSumItemForSellM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<RegisterCustomerM> registerCustomerFn(
    String? name,
    String? email,
    String? password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/new/customer'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"name": name, "email": email, "password": password}),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = RegisterCustomerM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return RegisterCustomerM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add Customer');
    }
  }

  Future<ViewRegisterCustomerM> viewRegisterCustomerFn() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/all/customer'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return ViewRegisterCustomerM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }

  Future<AddExpenseM> addExpenseFn(
    String? shipmentid,
    String? expensetype,
    String? expenseamount,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/admin/add/new/epense'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "shipmentid": shipmentid,
        "expensetype": expensetype,
        "amount": expensetype,
      }),
    );
    print('response statuscode ${response.statusCode}');

    print('Login check ${response.body}');

    if (response.statusCode == 201 || response.statusCode == 401) {
      var res = RegisterCustomerM.fromJson(jsonDecode(response.body));
      if (res.message == 'Data saved successfully!') {}
      return AddExpenseM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('FAild to add Customer');
    }
  }

  //view stock
  Future<StockDetM> viewStockFn(String shipmentid) async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/shipmentstock/$shipmentid'),
      headers: {'Content-Type': 'application/json'},
    );

    print('response statuscode ${response.statusCode}');
    print('Vegetable List Response: ${response.body}');

    if (response.statusCode == 200) {
      return StockDetM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch vegetable list');
    }
  }
}
