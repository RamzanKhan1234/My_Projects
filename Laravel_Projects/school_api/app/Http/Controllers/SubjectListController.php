<?php

namespace App\Http\Controllers;
use App\Models\SubjectList;

use Illuminate\Http\Request;

class SubjectListController extends Controller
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
        $request->validate([
            "class" => "required",
            "subjects" => "required",
        ]);
        return SubjectList::create($request->all());
    }

    public function getSubjectsByClass($class)
    {
        $subjects = SubjectList::where('class', $class)->get();

        if ($subjects->isEmpty()) {
            return response()->json(['message' => 'No subjects found for this class'], 404);
        }

        return response()->json(['subjects' => $subjects], 200);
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
