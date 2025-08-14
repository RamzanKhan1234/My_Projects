<?php

namespace App\Http\Controllers;

use App\Models\Shipmentperseonitemdet;
use App\Models\shipmentvendor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ShipmentperseonitemdetController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function store(Request $request)
    {
    // Validation
    $validated = $request->validate([
        'fruitandveg_name' => 'required|string',
        'cost_price' => 'required|string',
        'item_quantity' => 'required|string',
        'fruit_id' => 'required|string',
        'vendor_id' => 'required|string',
        'shipment_id' => 'required|string',
    ]);

    // Save to DB
    $data = Shipmentperseonitemdet::create($validated);

    // Return JSON response
    return response()->json([
        'message' => 'Data saved successfully!',
        'data' => $data
    ], 201);
    }

   
    //shipmet ma vendor ke cost price dakhna k liya
 public function getVendorsByShipment($shipment_id)
{
    // Step 1: Get distinct vendor_ids from shipmentperseonitemdets
    $vendorIds = Shipmentperseonitemdet::where('shipment_id', $shipment_id)
        ->select('vendor_id')
        ->distinct()
        ->pluck('vendor_id');

    // Step 2: Get vendor details from shipmentvendors using correct column
    $vendors = shipmentvendor::whereIn('id', $vendorIds)
        ->select('id as vendor_id', 'verdor_name') // ← corrected spelling
        ->get();

    return response()->json([
        'message' => 'Vendors found successfully',
        'data' => $vendors
    ], 200);
}

// 

public function getVendorShipmentItems($vendor_id, $shipment_id)
{
    $items = Shipmentperseonitemdet::where('vendor_id', $vendor_id)
        ->where('shipment_id', $shipment_id)
        ->get();

    if ($items->isEmpty()) {
        return response()->json([
            'message' => 'No items found for this vendor and shipment.',
            'data' => []
        ], 404);
    }

    return response()->json([
        'message' => 'Items found successfully.',
        'data' => $items
    ], 200);
}

// dono vendor ke fruit sum kr k return kary ga
public function getShipmentItems($shipmentId)
{
    $items = DB::table('shipmentperseonitemdets')
        ->where('shipment_id', $shipmentId)
        ->select(
            'fruit_id',
            'vendor_id',
            'fruitandveg_name',
            DB::raw('SUM(item_quantity) as total_quantity'),
            'cost_price'
        )
        ->groupBy('fruit_id', 'vendor_id', 'fruitandveg_name', 'cost_price')
        ->get();

    return response()->json([
        'message' => 'Aggregated data by shipment ID',
        'shipment_id' => $shipmentId,
        'itemssumforsell' => $items
    ]);
}

    

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */


    /**
     * Display the specified resource.
     */
       public function index()
{
    $data = Shipmentperseonitemdet::all();
    return response()->json($data);
}

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Shipmentperseonitemdet $shipmentperseonitemdet)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Shipmentperseonitemdet $shipmentperseonitemdet)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Shipmentperseonitemdet $shipmentperseonitemdet)
    {
        //
    }
}
