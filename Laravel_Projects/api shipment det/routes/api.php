<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\CustomerDetailsController;
use App\Http\Controllers\FuritsandvegitableController;
use App\Http\Controllers\SpecificvedorfruitandvegcostController;
use App\Http\Controllers\ShipmentvendorController;
use App\Http\Controllers\ShipmentController;
use App\Http\Controllers\ShipmentperseonitemdetController;
use App\Http\Controllers\ShipmentsellController;
use App\Http\Controllers\CustomerdetController;
use App\Http\Controllers\AdminLoginController;
use App\Http\Controllers\EmployeeController;
use App\Http\Controllers\ExpanseController;







/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/
route::get('/admin/view/all/customer',[CustomerDetailsController::class, 'index']);
route::post('/admin/add/customer/det',[CustomerDetailsController::class, 'store']);
route::get('/admin/view/customer/pdf/{id}',[CustomerDetailsController::class, 'viewPdf']);
route::get('/admin/view/customer/img/{user_id}',[CustomerDetailsController::class, 'adminviewcustomerimg']);
route::post('/admin/update/customer/det/{user_id}',[CustomerDetailsController::class, 'adminUpdateCustomerDet']);
route::delete('/admin/delete/customer/det/{user_id}',[CustomerDetailsController::class, 'deleteTeacherDet']);

//fruits crud 
route::post('/admin/add/furits',[FuritsandvegitableController::class, 'store']);
route::get('/admin/view/furits',[FuritsandvegitableController::class, 'index']);

//specific vender shiment cost price for all item

route::post('/admin/add/vendor/furits/cost',[SpecificvedorfruitandvegcostController::class, 'store']);
route::get('/admin/view/vendor/furits/cost',[SpecificvedorfruitandvegcostController::class, 'index']);
route::get('/admin/view/specific_vendor/furits/cost/{vendor_id}',[SpecificvedorfruitandvegcostController::class, 'getByVendorId']);

//add new vendor
route::post('/admin/add/new/vendor',[ShipmentvendorController::class, 'store']);
route::get('/admin/view/vendor',[ShipmentvendorController::class, 'index']);

//add new shipment aws noumber and date
route::post('/admin/add/new/shipment',[ShipmentController::class, 'store']);
route::get('/admin/view/new/shipment',[ShipmentController::class, 'index']);

//add new shipment aws noumber and date
route::post('/admin/add/new/shipment/det',[ShipmentperseonitemdetController::class, 'store']);
route::get('/admin/view/new/shipment/det',[ShipmentperseonitemdetController::class, 'index']);
route::get('/admin/view/specific/person/name/shipment/{shipmentid}',[ShipmentperseonitemdetController::class, 'getVendorsByShipment']);
route::get('/admin/view/venders/shipment/item/cost/{vendor_id}/{shipment_id}',[ShipmentperseonitemdetController::class, 'getVendorShipmentItems']);
route::get('/admin/view/sum/both/shipment/item/{shipmentid}',[ShipmentperseonitemdetController::class, 'getShipmentItems']);

//sell shipment
route::post('/admin/sell/new/shipment',[ShipmentsellController::class, 'store']);
route::get('/admin/sell/view/shipment',[ShipmentsellController::class, 'index']);
Route::get('/admin/view/specific/{shipmentId}', [ShipmentsellController::class, 'getBillsByShipmentId']);
Route::get('/admin/view/shipmentstock/{shipmentId}', [ShipmentsellController::class, 'shipmentStock']);

//add customer
route::post('/admin/add/new/customer',[CustomerdetController::class, 'store']);
route::get('/admin/view/all/customer',[CustomerdetController::class, 'index']);

//employee
route::post('/admin/add/new/employee',[EmployeeController::class, 'store']);


//adminauth
Route::post('/admin/register', [AdminLoginController::class, 'register']);
Route::post('/admin/login', [AdminLoginController::class, 'login']);

//expense shipment
route::post('/admin/add/new/epense',[ExpanseController::class, 'store'],);


//login customer
// route::get('/admin/view/all/customer',[ShipmentperseonitemdetController::class, 'index']);

route::post('/customer/login',[CustomerdetController::class, 'login']);
Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    
    
    return $request->user();
});
