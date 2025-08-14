<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Subject;
// use App\Models\Student;
use Illuminate\Validation\ValidationException;

class SubjectController extends Controller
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
            "roll_no" => "required",
            "std_name" => "required",
            "class" => "required",
            "subject1" => "required",
            "subject2" => "required",
            "subject3" => "required",
            "subject4" => "required",
            "subject5" => "required",
            "subject6" => "required",
            "std_id" => "required", 
        ]);
        return Subject::create($request->all());
    }


    public function getSubjectsByClass($class)
    {
        $subjects = Subject::where('class', $class)->get();

        if ($subjects->isEmpty()) {
            return response()->json(['message' => 'No subjects found for this class'], 404);
        }

        return response()->json($subjects, 200);
    }

    public function getStudentsByClassAndSubject($class, $subject)
    {
        // Fetch all relevant rows
        $students = Subject::where('class', $class)
                            ->where(function ($query) use ($subject) {
                                $query->where('subject1', $subject)
                                      ->orWhere('subject2', $subject)
                                      ->orWhere('subject3', $subject)
                                      ->orWhere('subject4', $subject)
                                      ->orWhere('subject5', $subject)
                                      ->orWhere('subject6', $subject);
                            })
                            ->get();
        if ($students->isEmpty()) {
            return response()->json(['message' => 'No students found for the given class and subject'], 404);
        }

        // Map the results to include only std_id, std_name, and the specified subject
        $response = $students->map(function ($student) use ($subject) {
            return [
                'std_id' => $student->std_id,
                'std_name' => $student->std_name,
                'subject' => $subject
            ];
        });

        return response()->json($response, 200);
    }

    // public function getStudentsByClassAndSubject($class, $subject)
    // {
    //     $students = Subject::where('class', $class)
    //                         ->where(function ($query) use ($subject) {
    //                             $query->where('subject1', $subject)
    //                                   ->orWhere('subject2', $subject)
    //                                   ->orWhere('subject3', $subject)
    //                                   ->orWhere('subject4', $subject)
    //                                   ->orWhere('subject5', $subject)
    //                                   ->orWhere('subject6', $subject);
    //                         })
    //                         ->get(['std_id', 'std_name']);

    //     if ($students->isEmpty()) {
    //         return response()->json(['message' => 'No students found for the given class and subject'], 404);
    //     }

    //     return response()->json($students, 200);
    // }

    //     public function getSubjectDetail($class, $subject)
    // {
    //     $subjects = Subject::where('class', $class)
    //                         // ->where('std_name', $std_name)
    //                         ->where(function ($query) use ($subject) {
    //                             $query->where('subject1', $subject)
    //                                   ->orWhere('subject2', $subject)
    //                                   ->orWhere('subject3', $subject)
    //                                   ->orWhere('subject4', $subject)
    //                                   ->orWhere('subject5', $subject)
    //                                   ->orWhere('subject6', $subject);
    //                         })
    //                         ->get();
    //     if ($subjects->isEmpty()) {
    //         return response()->json(['message' => 'Subject not found for the given student and class'], 404);
    //     }
    //     return response()->json($subjects, 200);
    // }

    // public function getSubjectDetails($class, $std_name, $subject)
    // {
    //     $subjects = Subject::where('class', $class)
    //                         ->where('std_name', $std_name)
    //                         ->where(function ($query) use ($subject) {
    //                             $query->where('subject1', $subject)
    //                                   ->orWhere('subject2', $subject)
    //                                   ->orWhere('subject3', $subject)
    //                                   ->orWhere('subject4', $subject)
    //                                   ->orWhere('subject5', $subject)
    //                                   ->orWhere('subject6', $subject);
    //                         })
    //                         ->get();

    //     if ($subjects->isEmpty()) {
    //         return response()->json(['message' => 'Subject not found for the given student and class'], 404);
    //     }

    //     return response()->json($subjects, 200);
    // }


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
