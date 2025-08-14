<?php

namespace App\Http\Controllers;

use App\Models\Shipment;
use Illuminate\Http\Request;

class ShipmentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function store(Request $request)
    {
    // Validation
    $validated = $request->validate([
        'aws_number' => 'required|string',
        'date' => 'required|string',
    ]);

    // Save to DB
    $data = Shipment::create($validated);

    // Return JSON response
    return response()->json([
        'message' => 'Data saved successfully!',
        'data' => $data
    ], 201);
    }

    // 'aws_number','date'

    /**
     * Show the form for creating a new resource.
     */
      public function index()
{
    $data = Shipment::all();
    return response()->json([
        'message' => "All Shipment Record",
        'data' => $data]);
}

    /**
     * Store a newly created resource in storage.
     */


    /**
     * Display the specified resource.
     */
    public function show(Shipment $shipment)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Shipment $shipment)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Shipment $shipment)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Shipment $shipment)
    {
        //
    }
}
