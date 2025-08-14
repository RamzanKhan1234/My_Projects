import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_supplies_shipment/admin/adminhome/shipment/newshipment.dart';
import 'package:green_supplies_shipment/apimodel/sellshipment/sellshipment.dart';
import 'package:green_supplies_shipment/apirepository.dart';
import 'package:green_supplies_shipment/cubit/manage_state.dart';

class ManageCubit extends Cubit<ApiState> {
  final Apirepository repository;
  ManageCubit(this.repository) : super(ApiState());

  Future<void> adminLogin(String email, String password) async {
    emit(
      state.copyWith(
        isLoadingAdminLogin: true,
        adminLoginData: null,
        adminLoginError: null,
        navigationFlags: {...state.navigationFlags, 'adminlogin': false},
      ),
    );

    try {
      final data = await repository.adminLoing(email, password);
      emit(
        state.copyWith(
          isLoadingAdminLogin: false,
          adminLoginData: data,
          navigationFlags: {
            ...state.navigationFlags,
            'adminlogin': true, // 👈 Navigation trigger
          },
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminLogin: false,
          adminLoginError: error.toString(),
        ),
      );
    }
  }

  Future<void> addVegetableCubit(String furits) async {
    emit(
      state.copyWith(
        isLoadingAdminAddVegetables: true,
        adminAddVegetables: null,
      ),
    );
    try {
      final data = await repository.addFruits(furits);
      emit(
        state.copyWith(
          isLoadingAdminAddVegetables: false,
          adminAddVegetables: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminAddVegetables: false,
          adminAddVegetablesError: error.toString(),
        ),
      );
      print(state.adminViewFruitsError.toString());
    }
  }

  Future<void> viewVegetableListCubit() async {
    emit(state.copyWith(isLoadingAdminViewFruits: true, adminViewFruits: null));

    try {
      final data = await repository.getVegetableList();
      emit(
        state.copyWith(isLoadingAdminViewFruits: false, adminViewFruits: data),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminViewFruits: false,
          adminViewFruitsError: error.toString(),
        ),
      );
    }
  }

  Future<void> addVendorCubit(String vendorname) async {
    emit(state.copyWith(isLoadingAdminAddVendor: true, adminAddVendor: null));

    try {
      final data = await repository.addVendor(vendorname);
      emit(
        state.copyWith(isLoadingAdminAddVendor: false, adminAddVendor: data),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminAddVendor: false,
          adminAddVendorError: error.toString(),
        ),
      );
    }
  }

  Future<void> viewVendorCubit() async {
    emit(
      state.copyWith(isLoadingAdminViewVendor: true, adminViewVendorM: null),
    );

    try {
      final data = await repository.viewAllVendorFn();
      emit(
        state.copyWith(isLoadingAdminViewVendor: false, adminViewVendorM: data),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminViewVendor: false,
          adminViewVendorError: error.toString(),
        ),
      );
    }
  }

  Future<void> assigneVendorFruitCostPriceCubit(
    String vendorname,
    String fruitname,
    String costprice,
    String fruitid,
    String vendorid,
  ) async {
    emit(
      state.copyWith(
        isLoadingAssigneVendorFruitCostPrice: true,
        assigneVendorFruitCostPrice: null,
      ),
    );

    try {
      final data = await repository.assigneVendorFruitCostPriceFn(
        vendorname,
        fruitname,
        costprice,
        fruitid,
        vendorid,
      );
      emit(
        state.copyWith(
          isLoadingAssigneVendorFruitCostPrice: false,
          assigneVendorFruitCostPrice: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAssigneVendorFruitCostPrice: false,
          assigneVendorFruitCostPriceError: error.toString(),
        ),
      );
    }
  }

  Future<void> adminViewSpecificVendorCostPriceCubit() async {
    emit(
      state.copyWith(
        isLoadingSpecificVendorCostPrice: true,
        specificVendorCostPrice: null,
      ),
    );

    try {
      final data = await repository.adminViewSpecificVendorCostPriceFn();
      emit(
        state.copyWith(
          isLoadingSpecificVendorCostPrice: false,
          specificVendorCostPrice: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingSpecificVendorCostPrice: false,
          specificVendorCostPriceError: error.toString(),
        ),
      );
    }
  }

  Future<void> addNewShipmentCubit(
    String shipmentNo,
    String shipmentDate,
  ) async {
    emit(state.copyWith(isLoadingAddNewShipment: true, addNewShipment: null));

    try {
      final data = await repository.addShipmentFn(shipmentNo, shipmentDate);
      emit(
        state.copyWith(isLoadingAddNewShipment: false, addNewShipment: data),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAddNewShipment: false,
          addNewShipmentError: error.toString(),
        ),
      );
    }
  }

  Future<void> viewAllShipmentCubit() async {
    emit(state.copyWith(isLoadingViewAllShipment: true, viewAllShipment: null));

    try {
      final data = await repository.viewAllShipmentFn();
      emit(
        state.copyWith(isLoadingViewAllShipment: false, viewAllShipment: data),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingViewAllShipment: false,
          viewAllShipmentError: error.toString(),
        ),
      );
    }
  }

  Future<void> addNewShipmentDetCubit(
    String fruitname,
    String costprice,
    String itemquantity,
    String fruitid,
    String vendorid,
    String shipmentid,
  ) async {
    emit(
      state.copyWith(
        isLoadingAdminAddShipmentDet: true,
        adminAddShipmentDet: null,
      ),
    );

    try {
      final data = await repository.adminAddShipmentDetFn(
        fruitname,
        costprice,
        itemquantity,
        fruitid,
        vendorid,
        shipmentid,
      );
      emit(
        state.copyWith(
          isLoadingAdminAddShipmentDet: false,
          adminAddShipmentDet: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminAddShipmentDet: false,
          adminAddShipmentDetError: error.toString(),
        ),
      );
    }
  }

  Future<void> vendorsShipmentDetCostCubit(String shipmentid) async {
    emit(
      state.copyWith(
        isLoadingVendorsNameViewShipmentCost: true,
        vendorsNameViewShipmentCostM: null,
      ),
    );

    try {
      final data = await repository.vendorsNameviewShipmentCostFn(shipmentid);
      emit(
        state.copyWith(
          isLoadingVendorsNameViewShipmentCost: false,
          vendorsNameViewShipmentCostM: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingVendorsNameViewShipmentCost: false,
          vendorsNameViewShipmentCostError: error.toString(),
        ),
      );
    }
  }

  Future<void> vendorShipmentItemCubit(
    String shipmentid,
    String vendorid,
  ) async {
    emit(
      state.copyWith(
        isLoadingVendorShipmentItem: true,
        vendorShipmentItemM: null,
      ),
    );

    try {
      final data = await repository.vendorShipmentItemCostFn(
        shipmentid,
        vendorid,
      );
      emit(
        state.copyWith(
          isLoadingVendorShipmentItem: false,
          vendorShipmentItemM: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingVendorShipmentItem: false,
          vendorShipmentItemError: error.toString(),
        ),
      );
    }
  }

  Future<void> sellShipmentCubit({
    required String date,
    required String customerId,
    required String customerName,
    required List<Items> items,
  }) async {
    emit(state.copyWith(isLoadingSellShipmentM: true, sellShipmentM: null));

    try {
      final response = await repository.sellShipmentFn(
        date: date,
        customerId: customerId,
        customerName: customerName,
        items: items,
      );

      emit(
        state.copyWith(isLoadingSellShipmentM: false, sellShipmentM: response),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingSellShipmentM: false,
          sellShipmentError: e.toString(),
        ),
      );
    }
  }

  Future<void> viewSellShipmentCubit(String shipmentid) async {
    emit(
      state.copyWith(isLoadingViewSellShipmentM: true, viewSellShipmentM: null),
    );

    try {
      final response = await repository.viewSpecificSellShipmentFn(shipmentid);

      emit(
        state.copyWith(
          isLoadingViewSellShipmentM: false,
          viewSellShipmentM: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingViewSellShipmentM: false,
          viewSellShipmentError: e.toString(),
        ),
      );
    }
  }

  Future<void> viewSumItemForSellCubit(String shipmentid) async {
    emit(
      state.copyWith(
        isLoadingViewSumItemForSellM: true,
        viewSumItemForSellM: null,
      ),
    );

    try {
      final response = await repository.viewSumItemForSellFn(shipmentid);

      emit(
        state.copyWith(
          isLoadingViewSumItemForSellM: false,
          viewSumItemForSellM: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingViewSumItemForSellM: false,
          viewSumItemForSellError: e.toString(),
        ),
      );
    }
  }

  Future<void> registerCustomerCubit(
    String name,
    String email,
    String password,
  ) async {
    emit(
      state.copyWith(isLoadingRegisterCustomer: true, registerCustomerM: null),
    );

    try {
      final data = await repository.registerCustomerFn(name, email, password);

      emit(
        state.copyWith(
          isLoadingRegisterCustomer: false,
          registerCustomerM: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingRegisterCustomer: false,
          addNewShipmentError: error
              .toString(), // Consider renaming this error key
        ),
      );
    }
  }

  Future<void> viewRegisterCustomerCubit() async {
    emit(
      state.copyWith(
        isLoadingViewRegisterCustomer: true,
        viewRegisterCustomerM: null,
      ),
    );

    try {
      final data = await repository.viewRegisterCustomerFn();
      emit(
        state.copyWith(
          isLoadingViewRegisterCustomer: false,
          viewRegisterCustomerM: data,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingViewRegisterCustomer: false,
          viewRegisterCustomerError: error.toString(),
        ),
      );
    }
  }

  Future<void> addExpenseCubit(
    String shipmentid,
    String expensetype,
    String expenseamount,
  ) async {
    emit(state.copyWith(isLoadingAddExpense: true, addExpenseM: null));

    try {
      final data = await repository.addExpenseFn(
        shipmentid,
        expensetype,
        expenseamount,
      );
      emit(state.copyWith(isLoadingAddExpense: false, addExpenseM: data));
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAddExpense: false,
          addExpenseError: error.toString(),
        ),
      );
    }
  }

  Future<void> viewStockCubit(String shipmentid) async {
    emit(state.copyWith(isLoadingStockDet: true, stockDetM: null));

    try {
      final data = await repository.viewStockFn(shipmentid);
      emit(state.copyWith(isLoadingStockDet: false, stockDetM: data));
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingStockDet: false,
          stockDetError: error.toString(),
        ),
      );
    }
  }

  void clearNavigationFlag(String screenKey) {
    final updatedFlags = {...state.navigationFlags, screenKey: false};
    emit(state.copyWith(navigationFlags: updatedFlags));
  }
}
