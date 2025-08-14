<?php

namespace App\Http\Controllers;
use App\Models\furitsandvegitable;
use Illuminate\Http\Request;

class FuritsandvegitableController extends Controller
{
    /**
     * Display a listing of the resource.
     */
   public function store(Request $request)
{
    // Validation
    $validated = $request->validate([
        'fruitveg_name' => 'required|string',
    ]);

    // Save to DB
    $data = furitsandvegitable::create($validated);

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
        $data = Furitsandvegitable::all();

        return response()->json([
            'Vegetable List' => $data
        ]);
    }

    /**
     * Store a newly created resource in storage.
     */
    // public function store(Request $request)
    // {
    //     //
    // }

    /**
     * Display the specified resource.
     */
    public function show(furitsandvegitable $furitsandvegitable)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(furitsandvegitable $furitsandvegitable)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, furitsandvegitable $furitsandvegitable)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(furitsandvegitable $furitsandvegitable)
    {
        //
    }
}
