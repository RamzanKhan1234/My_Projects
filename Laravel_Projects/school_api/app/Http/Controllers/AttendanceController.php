<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Attendance;

class AttendanceController extends Controller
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
        //
        $request->validate([
            'std_name' => 'required',
            'roll_no' => 'required',
            'subject' => 'required',
            'class' => 'required',
            'attendance' => 'required',
            'std_id' => 'required',
        ]);
        return Attendance::create($request->all());
    }

    public function getSubjectAttendance($roll_no, $class, $subject)
    {
        // Query the database for matching records
        $attendances = Attendance::where('roll_no', $roll_no)
                            ->where('class', $class)
                            ->where('subject', $subject)
                            ->get();

        // Check if any attendance records were found
        if ($attendances->isEmpty()) {
            return response()->json(['message' => 'Attendance not found for the given student, class, and subject'], 404);
        }

        // Return the matching records
        return response()->json($attendances, 200);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
