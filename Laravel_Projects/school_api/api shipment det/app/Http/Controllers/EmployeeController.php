<?php

namespace App\Http\Controllers;

use App\Models\Employee;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class EmployeeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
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
        public function store(Request $request)
    {
        // Check if email already exists
        $existing = Employee::where('email', $request->email)->first();
        if ($existing) {
            return response()->json([
                'message' => 'User already registered with this email.'
            ], 409); // 409 = Conflict
        }

        // Validate input
        $validated = $request->validate([
            'name' => 'required|string',
            'email' => 'required|email',
            'usertype' => 'required|string',
            'password' => 'required|string|min:6',
        ]);

        // Hash password and create user
        $validated['password'] = Hash::make($validated['password']);
        $customer = Employee::create($validated);

        return response()->json([
            'message' => 'Customer registered successfully.',
            'data' => $customer
        ], 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Employee $employee)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Employee $employee)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Employee $employee)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Employee $employee)
    {
        //
    }
}
