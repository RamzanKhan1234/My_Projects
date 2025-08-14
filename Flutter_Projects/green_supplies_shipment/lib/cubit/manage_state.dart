import 'package:green_supplies_shipment/apimodel/customer/registercustomerm.dart';
import 'package:green_supplies_shipment/apimodel/customer/viewregistercustomerm.dart';
import 'package:green_supplies_shipment/apimodel/expense/addexpnesm.dart';
import 'package:green_supplies_shipment/apimodel/furitsmodel/addvegetables.dart';
import 'package:green_supplies_shipment/apimodel/furitsmodel/viewfruitsm.dart';
import 'package:green_supplies_shipment/apimodel/authmodel/login.dart';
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

class ApiState {
  final bool isLoadingAdminLogin;
  final bool isLoadingAdminViewFruits;
  final bool isLoadingAdminAddVegetables;
  final bool isLoadingAdminAddVendor;
  final bool isLoadingAdminViewVendor;
  final bool isLoadingAssigneVendorFruitCostPrice;
  final bool isLoadingSpecificVendorCostPrice;
  final bool isLoadingAddNewShipment;
  final bool isLoadingViewAllShipment;
  final bool isLoadingAdminAddShipmentDet;
  final bool isLoadingVendorsNameViewShipmentCost;
  final bool isLoadingVendorShipmentItem;
  final bool isLoadingSellShipmentM;
  final bool isLoadingViewSellShipmentM;
  final bool isLoadingViewSumItemForSellM;
  final bool isLoadingRegisterCustomer;
  final bool isLoadingViewRegisterCustomer;
  final bool isLoadingAddExpense;
  final bool isLoadingStockDet;
  final AdminLoginM? adminLoginData;
  final VegetableListM? adminViewFruits;
  final AddVegetableM? adminAddVegetables;
  final AddVendorM? adminAddVendor;
  final AllVendorsM? adminViewVendorM;
  final AssigneVendorCostPriceM? assigneVendorFruitCostPrice;
  final AdminViewSpecificVendorCostPriceM? specificVendorCostPrice;
  final AssigneShipmentM? addNewShipment;
  final AdminViewAllShipmentM? viewAllShipment;
  final AddShipmentDetM? adminAddShipmentDet;
  final VendorShipmentDetCostM? vendorsNameViewShipmentCostM;
  final VendorShipmentItemCostM? vendorShipmentItemM;
  final SellShipmentM? sellShipmentM;
  final ViewSpecificSellShipmentM? viewSellShipmentM;
  final ViewSumItemForSellM? viewSumItemForSellM;
  final RegisterCustomerM? registerCustomerM;
  final ViewRegisterCustomerM? viewRegisterCustomerM;
  final StockDetM? stockDetM;
  final AddExpenseM? addExpenseM;
  final String? adminLoginError;
  final String? adminViewFruitsError;
  final String? adminAddVegetablesError;
  final String? adminAddVendorError;
  final String? adminViewVendorError;
  final String? assigneVendorFruitCostPriceError;
  final String? specificVendorCostPriceError;
  final String? addNewShipmentError;
  final String? viewAllShipmentError;
  final String? adminAddShipmentDetError;
  final String? vendorsNameViewShipmentCostError;
  final String? vendorShipmentItemError;
  final String? sellShipmentError;
  final String? viewSellShipmentError;
  final String? viewSumItemForSellError;
  final String? registerCustomerError;
  final String? viewRegisterCustomerError;
  final String? addExpenseError;
  final String? stockDetError;
  final Map<String, bool> navigationFlags;

  ApiState({
    this.isLoadingAdminLogin = false,
    this.isLoadingAdminViewFruits = false,
    this.isLoadingAdminAddVegetables = false,
    this.isLoadingAdminAddVendor = false,
    this.isLoadingAdminViewVendor = false,
    this.isLoadingAssigneVendorFruitCostPrice = false,
    this.isLoadingSpecificVendorCostPrice = false,
    this.isLoadingAddNewShipment = false,
    this.isLoadingViewAllShipment = false,
    this.isLoadingAdminAddShipmentDet = false,
    this.isLoadingVendorsNameViewShipmentCost = false,
    this.isLoadingVendorShipmentItem = false,
    this.isLoadingSellShipmentM = false,
    this.isLoadingViewSellShipmentM = false,
    this.isLoadingViewSumItemForSellM = false,
    this.isLoadingRegisterCustomer = false,
    this.isLoadingViewRegisterCustomer = false,
    this.isLoadingAddExpense = false,
    this.isLoadingStockDet = false,
    this.adminLoginData,
    this.adminViewFruits,
    this.adminAddVegetables,
    this.adminAddVendor,
    this.adminViewVendorM,
    this.assigneVendorFruitCostPrice,
    this.specificVendorCostPrice,
    this.addNewShipment,
    this.viewAllShipment,
    this.adminAddShipmentDet,
    this.vendorsNameViewShipmentCostM,
    this.vendorShipmentItemM,
    this.sellShipmentM,
    this.viewSellShipmentM,
    this.viewSumItemForSellM,
    this.registerCustomerM,
    this.viewRegisterCustomerM,
    this.addExpenseM,
    this.stockDetM,
    this.adminLoginError,
    this.adminViewFruitsError,
    this.adminAddVegetablesError,
    this.adminAddVendorError,
    this.adminViewVendorError,
    this.assigneVendorFruitCostPriceError,
    this.specificVendorCostPriceError,
    this.addNewShipmentError,
    this.viewAllShipmentError,
    this.adminAddShipmentDetError,
    this.vendorsNameViewShipmentCostError,
    this.vendorShipmentItemError,
    this.sellShipmentError,
    this.viewSumItemForSellError,
    this.viewSellShipmentError,
    this.registerCustomerError,
    this.viewRegisterCustomerError,
    this.addExpenseError,
    this.stockDetError,
    this.navigationFlags = const {},
  });
  ApiState copyWith({
    bool? isLoadingAdminLogin,
    bool? isLoadingAdminViewFruits,
    bool? isLoadingAdminAddVegetables,
    bool? isLoadingAdminAddVendor,
    bool? isLoadingAdminViewVendor,
    bool? isLoadingAssigneVendorFruitCostPrice,
    bool? isLoadingSpecificVendorCostPrice,
    bool? isLoadingAddNewShipment,
    bool? isLoadingViewAllShipment,
    bool? isLoadingAdminAddShipmentDet,
    bool? isLoadingVendorsNameViewShipmentCost,
    bool? isLoadingVendorShipmentItem,
    bool? isLoadingSellShipmentM,
    bool? isLoadingViewSellShipmentM,
    bool? isLoadingViewSumItemForSellM,
    bool? isLoadingRegisterCustomer,
    bool? isLoadingViewRegisterCustomer,
    bool? isLoadingAddExpense,
    bool? isLoadingStockDet,
    AdminLoginM? adminLoginData,
    VegetableListM? adminViewFruits,
    AddVegetableM? adminAddVegetables,
    AddVendorM? adminAddVendor,
    AllVendorsM? adminViewVendorM,
    AssigneVendorCostPriceM? assigneVendorFruitCostPrice,
    AdminViewSpecificVendorCostPriceM? specificVendorCostPrice,
    AssigneShipmentM? addNewShipment,
    AdminViewAllShipmentM? viewAllShipment,
    AddShipmentDetM? adminAddShipmentDet,
    VendorShipmentDetCostM? vendorsNameViewShipmentCostM,
    VendorShipmentItemCostM? vendorShipmentItemM,
    SellShipmentM? sellShipmentM,
    ViewSpecificSellShipmentM? viewSellShipmentM,
    ViewSumItemForSellM? viewSumItemForSellM,
    RegisterCustomerM? registerCustomerM,
    ViewRegisterCustomerM? viewRegisterCustomerM,
    AddExpenseM? addExpenseM,
    StockDetM? stockDetM,
    String? adminLoginError,
    String? adminViewFruitsError,
    String? adminAddVegetablesError,
    String? adminAddVendorError,
    String? adminViewVendorError,
    String? assigneVendorFruitCostPriceError,
    String? specificVendorCostPriceError,
    String? addNewShipmentError,
    String? viewAllShipmentError,
    String? adminAddShipmentDetError,
    String? vendorsNameViewShipmentCostError,
    String? vendorShipmentItemError,
    String? sellShipmentError,
    String? viewSellShipmentError,
    String? viewSumItemForSellError,
    String? registerCustomerError,
    String? viewRegisterCustomerError,
    String? addExpenseError,
    String? stockDetError,
    Map<String, bool>? navigationFlags,
  }) {
    return ApiState(
      isLoadingAdminLogin: isLoadingAdminLogin ?? this.isLoadingAdminLogin,
      isLoadingAdminViewFruits:
          isLoadingAdminViewFruits ?? this.isLoadingAdminViewFruits,
      isLoadingAdminAddVegetables:
          isLoadingAdminAddVegetables ?? this.isLoadingAdminAddVegetables,
      isLoadingAdminAddVendor:
          isLoadingAdminAddVendor ?? this.isLoadingAdminAddVendor,
      isLoadingAdminViewVendor:
          isLoadingAdminViewVendor ?? this.isLoadingAdminViewVendor,
      isLoadingAssigneVendorFruitCostPrice:
          isLoadingAssigneVendorFruitCostPrice ??
          this.isLoadingAssigneVendorFruitCostPrice,
      isLoadingSpecificVendorCostPrice:
          isLoadingSpecificVendorCostPrice ??
          this.isLoadingSpecificVendorCostPrice,
      isLoadingAddNewShipment:
          isLoadingAddNewShipment ?? this.isLoadingAddNewShipment,
      isLoadingViewAllShipment:
          isLoadingViewAllShipment ?? this.isLoadingViewAllShipment,
      isLoadingAdminAddShipmentDet:
          isLoadingAdminAddShipmentDet ?? this.isLoadingAdminAddShipmentDet,
      isLoadingVendorsNameViewShipmentCost:
          isLoadingVendorsNameViewShipmentCost ??
          this.isLoadingVendorsNameViewShipmentCost,
      isLoadingVendorShipmentItem:
          isLoadingVendorShipmentItem ?? this.isLoadingVendorShipmentItem,
      isLoadingSellShipmentM:
          isLoadingSellShipmentM ?? this.isLoadingSellShipmentM,
      isLoadingViewSellShipmentM:
          isLoadingViewSellShipmentM ?? this.isLoadingViewSellShipmentM,
      isLoadingViewSumItemForSellM:
          isLoadingViewSumItemForSellM ?? this.isLoadingViewSumItemForSellM,
      isLoadingRegisterCustomer:
          isLoadingRegisterCustomer ?? this.isLoadingRegisterCustomer,
      isLoadingViewRegisterCustomer:
          isLoadingViewRegisterCustomer ?? this.isLoadingViewRegisterCustomer,
      isLoadingAddExpense: isLoadingAddExpense ?? this.isLoadingAddExpense,
      isLoadingStockDet: isLoadingStockDet ?? this.isLoadingStockDet,
      adminLoginData: adminLoginData ?? this.adminLoginData,
      adminViewFruits: adminViewFruits ?? this.adminViewFruits,
      adminAddVegetables: adminAddVegetables ?? this.adminAddVegetables,
      adminAddVendor: adminAddVendor ?? this.adminAddVendor,
      adminViewVendorM: adminViewVendorM ?? this.adminViewVendorM,
      assigneVendorFruitCostPrice:
          assigneVendorFruitCostPrice ?? this.assigneVendorFruitCostPrice,
      specificVendorCostPrice:
          specificVendorCostPrice ?? this.specificVendorCostPrice,
      addNewShipment: addNewShipment ?? this.addNewShipment,
      viewAllShipment: viewAllShipment ?? this.viewAllShipment,
      adminAddShipmentDet: adminAddShipmentDet ?? this.adminAddShipmentDet,
      vendorsNameViewShipmentCostM:
          vendorsNameViewShipmentCostM ?? this.vendorsNameViewShipmentCostM,
      vendorShipmentItemM: vendorShipmentItemM ?? this.vendorShipmentItemM,
      sellShipmentM: sellShipmentM ?? this.sellShipmentM,
      viewSellShipmentM: viewSellShipmentM ?? this.viewSellShipmentM,
      viewSumItemForSellM: viewSumItemForSellM ?? this.viewSumItemForSellM,
      registerCustomerM: registerCustomerM ?? this.registerCustomerM,
      viewRegisterCustomerM:
          viewRegisterCustomerM ?? this.viewRegisterCustomerM,
      addExpenseM: addExpenseM ?? this.addExpenseM,
      stockDetM: stockDetM ?? this.stockDetM,
      adminLoginError: adminLoginError ?? this.adminLoginError,
      adminViewFruitsError: adminViewFruitsError ?? this.adminViewFruitsError,
      adminAddVegetablesError:
          adminAddVegetablesError ?? this.adminAddVegetablesError,
      adminAddVendorError: adminAddVendorError ?? this.adminAddVendorError,
      adminViewVendorError: adminViewVendorError ?? this.adminViewVendorError,
      assigneVendorFruitCostPriceError:
          assigneVendorFruitCostPriceError ??
          this.assigneVendorFruitCostPriceError,
      specificVendorCostPriceError:
          specificVendorCostPriceError ?? this.specificVendorCostPriceError,
      addNewShipmentError: addNewShipmentError ?? this.addNewShipmentError,
      viewAllShipmentError: viewAllShipmentError ?? this.viewAllShipmentError,
      adminAddShipmentDetError:
          adminAddShipmentDetError ?? this.adminAddShipmentDetError,
      vendorsNameViewShipmentCostError:
          vendorsNameViewShipmentCostError ??
          this.vendorsNameViewShipmentCostError,
      vendorShipmentItemError:
          vendorShipmentItemError ?? this.vendorShipmentItemError,
      sellShipmentError: sellShipmentError ?? this.sellShipmentError,
      viewSumItemForSellError:
          viewSumItemForSellError ?? this.viewSumItemForSellError,
      registerCustomerError:
          registerCustomerError ?? this.registerCustomerError,
      viewRegisterCustomerError:
          viewRegisterCustomerError ?? this.viewRegisterCustomerError,
      addExpenseError: addExpenseError ?? this.addExpenseError,
      stockDetError: stockDetError ?? this.stockDetError,
      navigationFlags: navigationFlags ?? this.navigationFlags,
    );
  }
}
