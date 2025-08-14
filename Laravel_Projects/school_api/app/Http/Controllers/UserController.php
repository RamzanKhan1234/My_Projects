<?php

namespace App\Http\Controllers;
use App\Models\User;
use App\Models\image;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    public function registerUser(Request $request){
        $request->validate([
           'name' => 'required',
           'email' => 'required|email',
           'usertype' => 'required',
           'password' => 'required|confirmed',
        ]);

        $existingUser = User::where('email', $request->email)->first();

        if ($existingUser) {
            return response()->json(['message' => 'User already exists'], 422); // 422 for Unprocessable Entity
        }
    

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'usertype' => $request->usertype,
            'password' => Hash::make($request->password),
        ]);

        $token = $user->createToken('mytoken')->plainTextToken;

        return response([
            'user' => $user,
            'token' => $token,
        ], 201);
    }

    function indexx($id){
        $user = User::find($id);

        if($user)
        {
            return response()->json([
                'user' => $user,
            ],200);
        }
        else{
            return response()->json([
                "message" => 'user not fount',
            ],404);
        }
        // return User::find(1);
    }

    public function logout(){
        auth()->user()->tokens()->delete();
        return response([
            "Message:" => " Logut Successfully!!",
        ], 200);
    }

    public function login(Request $request){
        $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);
        $user = User::where('email', $request->email)->first();
        if(!$user || !Hash::check($request->password, $user->password)){
            return response([
                "message" => "the provided credintial are incorrect",
            ],401);
        }

        $token = $user->createToken('mytoken')->plainTextToken;

        return response([
            'user' => $user,
            'token' => $token
        ]);
    }
    public function upload(Request $request){
        $validator = Validator::make($request->all(),[
            'image' => 'required|mimes:png,jpg,jpeg,gif'
        ]);

        if($validator->fails()){
            return response()->json([
                'status' => false,
                'message' => 'please fix the error',
                'error' => $validator->errors(),
            ]);
        }
        $img = $request->image;
        $ext = $img->getClientOriginalExtension();
        $imageName = time().'.'.$ext;
        $img->move(public_path().'/upload/', $imageName);

        $image = new Image;
        $image->image = $imageName;
        $image->save();

        return response()->json([
            'status' => true,
            'message' => 'image successfully upload',
            'path' => asset('/upload/'.$imageName),
            'data' => $image,
        ]);

    }


}
