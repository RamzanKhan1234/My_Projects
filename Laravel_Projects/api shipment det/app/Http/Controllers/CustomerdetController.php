<?php

namespace App\Http\Controllers;

use App\Models\customerdet;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class CustomerdetController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function store(Request $request)
{
    // Check if email already exists
    $existing = customerdet::where('email', $request->email)->first();
    if ($existing) {
        return response()->json([
            'message' => 'User already registered with this email.'
        ], 409); // 409 = Conflict
    }

    // Validate input
    $validated = $request->validate([
        'name' => 'required|string',
        'email' => 'required|email',
        'password' => 'required|string|min:6',
    ]);

    // Hash password and create user
    $validated['password'] = Hash::make($validated['password']);
    $customer = customerdet::create($validated);

    return response()->json([
        'message' => 'Customer registered successfully.',
        'data' => $customer
    ], 201);
}



    public function login(Request $request)
{
    $request->validate([
        'email' => 'required|email',
        'password' => 'required|string',
    ]);

    $customer = customerdet::where('email', $request->email)->first();

    if (!$customer || !Hash::check($request->password, $customer->password)) {
        return response()->json([
            'message' => 'Invalid credentials',
        ], 401);
    }

    $token = $customer->createToken('customer-token')->plainTextToken;

    return response()->json([
        'message' => 'Login successful',
        'token' => $token,
        'user' => $customer
    ]);
}   

     public function index()
    {
        $data = customerdet::all();
        return response()->json([
            'status' => 'All Customer',
            'data' => $data]);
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
    public function show(customerdet $customerdet)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(customerdet $customerdet)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, customerdet $customerdet)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(customerdet $customerdet)
    {
        //
    }
}
