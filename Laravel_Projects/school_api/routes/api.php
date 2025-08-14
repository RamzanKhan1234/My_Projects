<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\StudentController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\TeacherController;
use App\Http\Controllers\SubjectController;
use App\Http\Controllers\AttendanceController;
use App\Http\Controllers\SubjectListController;
use App\Http\Controllers\AssignedTeacherSubjectController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::middleware('auth:sanctum')->get('/students1', [StudentController::class,'index']);

// route::get("/school",function(){
//     return "this is school function";
// });

//this is public method 
route::post('assigend/subject/teacher', [AssignedTeacherSubjectController::class, 'assingedsub']);
route::post('subject/list/assigned',[SubjectListController::class, 'store']);
route::post('/register',[UserController::class, 'registerUser']);
route::post('/login', [UserController::class,'login']);
Route::get('/student/{id}', [UserController::class, 'indexx']);//access the student object by using user_id
Route::post('/teacher', [TeacherController::class, 'store']);
Route::post('/add/subject',[SubjectController::class, 'store']);
Route::get('/search/class/{search}', [SubjectController::class, 'getSubjectsByClass']);
Route::get('/listsubject/search/class/{search}', [SubjectListController::class, 'getSubjectsByClass']);
Route::get('/subjects/class/{class}/subject/{subject}', [SubjectController::class, 'getStudentsByClassAndSubject']);
Route::post('/add/attendance', [AttendanceController::class, 'store']);
Route::get('/attendance/rollno/{roll_no}/{class}/{subject}', [AttendanceController::class, 'getSubjectAttendance']);
Route::post('/upload', [UserController::class, 'upload']);
// route::get('/students', [StudentController::class,'index']);
// route::get('/students/{id}', [StudentController::class,'show']);
// route::post('/students', [StudentController::class,'store']);
// route::put('/students/{id}', [StudentController::class, 'update']);
// route::delete('/students/{id}', [StudentController::class, 'destroy']);
// route::get('/students/search/city/{city}', [StudentController::class, 'searchcity']);
// route::get('/students/search/name/{name}', [StudentController::class, 'searchname']);
    route::middleware(['auth:sanctum'])->group(function(){
    route::get('/students', [StudentController::class,'index']);
    route::get('/students/{id}', [StudentController::class,'show']);
    route::post('/students', [StudentController::class,'store']);
    route::put('/students/{id}', [StudentController::class, 'update']);
    route::delete('/students/{id}', [StudentController::class, 'destroy']);
    route::get('/students/search/city/{city}', [StudentController::class, 'searchcity']);
    route::get('/students/search/name/{name}', [StudentController::class, 'searchname']);
    route::post('/logout', [UserController::class,'logout']);
});