<?php

namespace App\Http\Controllers;

use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LoginController extends Controller
{
    public function index()
    {
        return view('pages.login');
    }

    public function login(Request $request)
    {
        $validated = $request->validate([
            'email' => 'required|string|email',
            'password' => 'required|string',
        ]);
        try {
            if (Auth::attempt($validated)) {
                $request->session()->regenerate();
                return redirect()->intended('dashboard');
            }
            return back()->with(
                'error',
                'User not found'
            );
        } catch (Exception $e) {
            return back()->with('error', $e->getMessage());
        }
    }

    public function logout(Request $request)
    { {
            Auth::logout();
            $request->session()->invalidate();
            return redirect('auth');
        }
    }
}
