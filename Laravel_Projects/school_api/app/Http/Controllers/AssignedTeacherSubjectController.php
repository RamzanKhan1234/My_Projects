<?php

namespace App\Http\Controllers;

use App\Models\AssignedTeacherSubject;
use Illuminate\Http\Request;

class AssignedTeacherSubjectController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
    }
 
    //Assigned Subject to teacher

    public function assingedsub(Request $request)
    {
        $request -> validate([
        'teachername' => 'required',
        'teacherid' => 'required',
        'class' => 'required',
        'subject' => 'required',
        ]);
        $assignedsubteac = AssignedTeacherSubject::create($request->all());

        return response()->json(['assignedsubteac' => $assignedsubteac]);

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
