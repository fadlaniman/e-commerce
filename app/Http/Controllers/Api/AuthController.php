<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    /** 
     * Store a newly created resource in storage.
     */
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        if (Auth::attempt($credentials)) {
            $token = $request->user()->createToken('auth-token')->plainTextToken;
            return response()->json([
                'token' => $token,
            ]);
        }
        return response()->json([
            'message' => 'Error',
        ]);
    }
    public function register(Request $request)
    {
        $validated = $request->validate([
            'firstName' => 'required',
            'lastName' => 'required',
            'email' => 'required|email',
            'phone' => 'required',
            'password' => 'required',
        ]);

        $users = new User;
        $users->firstName = $validated['firstName'];
        $users->lastName = $validated['lastName'];
        $users->email = $validated['email'];
        $users->phone = $validated['phone'];
        $users->password = Hash::make($validated['password']);
        $users->save();
        return response()->json([
            'message' => 'success',
        ]);
    }

    /**
     * Display the specified resource.
     */

    public function logout(Request $request)
    {
        if ($request->user()) {
            $request->user()->currentAccessToken()->delete();
            return response()->json([
                'message' => 'Successfully logged out',
            ]);
        }
        return response()->json([
            'message' => 'Failed logged out',
        ]);
    }
}
