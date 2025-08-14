<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Student;

class StudentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return Student::all();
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
        $request->validate([
            'name' => 'required',
            'roll_no' => 'required',
            'subjects' => 'required',
            'section' => 'required',
            'class' => 'required',
            'city' => 'required',
            'fees' => 'required',
            'user_id'=> 'required',
        ]);
        return Student::create($request->all());
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        return Student::find($id);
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
        $student = Student::find($id);
        $student->update($request->all());
        return $student;

    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
        return Student::find($id)->find($id)->delete();
    }


      /**
     * search based on city.
     */
    public function searchcity($city)
    {
        //
        return Student::where('city',$city)->get();
    }

       /**
     * search based on city.
     */
    public function searchname($name)
    {
        //
        return Student::where('name',$name)->get();
    }
}
