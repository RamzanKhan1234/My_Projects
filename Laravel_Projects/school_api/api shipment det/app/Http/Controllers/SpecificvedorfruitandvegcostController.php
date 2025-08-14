<?php

namespace App\Http\Controllers;

use App\Models\specificvedorfruitandvegcost;
use Illuminate\Http\Request;

class SpecificvedorfruitandvegcostController extends Controller
{
    /**
     * Display a listing of the resource.
     */
     public function store(Request $request)
{
    // Validation
    $validated = $request->validate([
        'vendor_name' => 'required|string',
        'fruitandveg_name' => 'required|string',
        'fruitveg_costprice' => 'required|string',
        'fruitveg_id' => 'required|string',
        'vendor_id' => 'required|string',
    ]);

    // Save to DB
    $data = specificvedorfruitandvegcost::create($validated);

    // Return JSON response
    return response()->json([
        'message' => 'Data saved successfully!',
        'data' => $data
    ], 201);
}

public function getByVendorId($vendorId)
{
    // Get all entries with the specific vendor_id
    $data = specificvedorfruitandvegcost::where('vendor_id', $vendorId)->get();

    // Check if data exists
    if ($data->isEmpty()) {
        return response()->json([
            'message' => 'No data found for this vendor',
            'data' => []
        ], 404);
    }

    return response()->json([
        'message' => 'Vendor Fruit Cost Price',
        'data' => $data
    ], 200);
}




public function index()
{
    $data = specificvedorfruitandvegcost::all();
    return response()->json([
        'message' => 'Vendor Fruit Cost Price',
        'data'  => $data]);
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
    public function show(specificvedorfruitandvegcost $specificvedorfruitandvegcost)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(specificvedorfruitandvegcost $specificvedorfruitandvegcost)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, specificvedorfruitandvegcost $specificvedorfruitandvegcost)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(specificvedorfruitandvegcost $specificvedorfruitandvegcost)
    {
        //
    }
}
