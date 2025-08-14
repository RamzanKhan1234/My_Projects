<?php

namespace App\Http\Controllers;

use App\Models\Expanse;
use Illuminate\Http\Request;

class ExpanseController extends Controller
{
    /**
     * Display a listing of the resource.
     */
     public function store(Request $request)
    {
    // Validation
    $validated = $request->validate([
        'shipmentid' => 'string',
        'expensetype' => 'string',
        'amount' => 'string',
    ]);

    



    // Save to DB
    $data = Expanse::create($validated);

    // Return JSON response
    return response()->json([
        'message' => 'Data saved successfully!',
        'data' => $data
    ], 201);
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
    public function show(Expanse $expanse)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Expanse $expanse)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Expanse $expanse)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Expanse $expanse)
    {
        //
    }
}
