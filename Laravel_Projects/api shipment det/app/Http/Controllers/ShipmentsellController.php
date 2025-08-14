<?php

namespace App\Http\Controllers;

use App\Models\Shipmentsell;
use Illuminate\Http\Request;

class ShipmentsellController extends Controller
{
    /**
     * Display a listing of the resource.
     */

public function store(Request $request)
{
    $validated = $request->validate([
        'date' => 'required|string',
        'customer_id' => 'required|string',
        'customer_name' => 'required|string',
        'items' => 'required|array',
    ]);

    // ✅ Get highest numeric bill_serial only (ignore BILL-xxx)
    $lastBill = \App\Models\Shipmentsell::whereRaw('bill_serial REGEXP "^[0-9]+$"')
        ->orderByRaw('CAST(bill_serial AS UNSIGNED) DESC')
        ->first();

    if ($lastBill) {
        $billSerial = (int)$lastBill->bill_serial + 1;
    } else {
        $billSerial = 11111; // Start number
    }

    $savedItems = [];

    foreach ($validated['items'] as $item) {
        $savedItems[] = \App\Models\Shipmentsell::create([
            'bill_serial' => $billSerial,
            'date' => $validated['date'],
            'fruitandveg_name' => $item['fruitandveg_name'],
            'cost_price' => $item['cost_price'],
            'sell_price' => $item['sell_price'],
            'item_quantity' => $item['item_quantity'],
            'customer_id' => $validated['customer_id'],
            'customer_name' => $validated['customer_name'],
            'fruit_id' => $item['fruit_id'],
            'vendor_id' => $item['vendor_id'],
            'shipment_id' => $item['shipment_id'],
        ]);
    }

    return response()->json([
        'message' => 'Bill created successfully!',
        'bill_serial' => $billSerial,
        'items' => $savedItems,
    ], 201);
}



//view specific shipment

public function getBillsByShipmentId($shipmentId)
{
    $bills = \App\Models\Shipmentsell::where('shipment_id', $shipmentId)->get();

    if ($bills->isEmpty()) {
        return response()->json([
            'message' => 'No bills found for this shipment ID.',
            'data' => []
        ], 404);
    }

    return response()->json([
        'message' => 'Bills retrieved successfully.',
        'data' => $bills
    ], 200);
}



    // public function store(Request $request)
    // {
    // // Validation
    // $validated = $request->validate([
    //     'date' => 'required|string',
    //     'fruitandveg_name' => 'required|string',
    //     'cost_price' => 'required|string',
    //     'sell_price' => 'required|string',
    //     'customer_name' => 'required|string',
    //     'item_quantity' => 'required|string',
    //     'customer_id' => 'required|string',
    //     'fruit_id' => 'required|string',
    //     'vendor_id' => 'required|string',
    //     'shipment_id' => 'required|string',
    // ]);

    // // Save to DB
    // $data = Shipmentsell::create($validated);

    // // Return JSON response
    // return response()->json([
    //     'message' => 'Data saved successfully!',
    //     'data' => $data
    // ], 201);
    // }

       public function index()
{
    $data = Shipmentsell::all();
    return response()->json($data);
}

    
    //  $table->string('date');
    //         $table->string('fruitandveg_name');
    //         $table->string('cost_price');
    //         $table->string('sell_price');
    //         $table->string('customer_name');
    //         $table->string('item_quantity'); // price as string
    //         $table->string('customer_id');
    //         $table->string('fruit_id');
    //         $table->string('vendor_id');
    //         $table->string('shipment_id');

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    public function shipmentStock($shipment_id)
{
    // Shipment table ka total quantity per fruit/vendor
    $shipmentData = \App\Models\Shipmentperseonitemdet::select(
            'vendor_id',
            'fruit_id',
            'fruitandveg_name',
            \DB::raw('SUM(item_quantity) as total_quantity')
        )
        ->where('shipment_id', $shipment_id)
        ->groupBy('vendor_id', 'fruit_id', 'fruitandveg_name')
        ->get();

    // Seller table ka total sell quantity per fruit/vendor
    $sellData = \App\Models\Shipmentsell::select(
            'vendor_id',
            'fruit_id',
            \DB::raw('SUM(item_quantity) as sold_quantity')
        )
        ->where('shipment_id', $shipment_id)
        ->groupBy('vendor_id', 'fruit_id')
        ->get();

    // Sell data ko easy lookup banane ke liye array me convert
    $sellMap = [];
    foreach ($sellData as $sell) {
        $sellMap[$sell->vendor_id][$sell->fruit_id] = $sell->sold_quantity;
    }

    // Final result calculate
    $result = [];
    foreach ($shipmentData as $ship) {
        $soldQty = $sellMap[$ship->vendor_id][$ship->fruit_id] ?? 0;

        $remaining = $ship->total_quantity - $soldQty;
        $excess = 0;

        // Agar sold zyada hai to excess calculate karo
        if ($remaining < 0) {
            $excess = abs($remaining);
            $remaining = 0;
        }

        $result[] = [
            'vendor_id' => $ship->vendor_id,
            'fruit_id' => $ship->fruit_id,
            'fruitandveg_name' => $ship->fruitandveg_name,
            'total_quantity' => $ship->total_quantity,
            'sold_quantity' => $soldQty,
            'remaining_stock' => $remaining,
            'excess_quantity' => $excess
        ];
    }

    return response()->json([
        'shipment_id' => $shipment_id,
        'stock' => $result
    ]);
}   

    /**
     * Store a newly created resource in storage.
     */

    /**
     * Display the specified resource.
     */
    public function show(Shipmentsell $shipmentsell)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Shipmentsell $shipmentsell)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Shipmentsell $shipmentsell)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Shipmentsell $shipmentsell)
    {
        //
    }
}
