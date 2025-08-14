<?php

namespace App\Http\Controllers;

use App\Models\shipmentvendor;
use Illuminate\Http\Request;

class ShipmentvendorController extends Controller
{
    /**
     * Display a listing of the resource.
     */
     public function store(Request $request)
    {
    // Validation
    $validated = $request->validate([
        'verdor_name' => 'required|string',
    ]);

    // Save to DB
    $data = shipmentvendor::create($validated);

    // Return JSON response
    return response()->json([
        'message' => 'Data saved successfully!',
        'data' => $data
    ], 201);
    }

    /**
     * Show the form for creating a new resource.
     */
public function index()
{
    $data = shipmentvendor::all();

return response()->json([
    "status" => true,
    "message" => "Vendors fetched successfully",
    "data" => $data
]);
}
    /**
     * Store a newly created resource in storage.
     */
    

    /**
     * Display the specified resource.
     */
    public function show(shipmentvendor $shipmentvendor)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(shipmentvendor $shipmentvendor)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, shipmentvendor $shipmentvendor)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(shipmentvendor $shipmentvendor)
    {
        //
    }
}
