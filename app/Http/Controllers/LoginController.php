<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Admin;

class LoginController extends Controller
{
    public function index()
    {
        if (session()->has('admin')) {
            return redirect('/admin');
        }

        return view('front.login');
    }

    public function authenticate(Request $request)
    {
        $request->validate([
            'username' => 'required',
            'password' => 'required'
        ], [
            'username.required' => 'Username harus diisi.',
            'password.required' => 'Password harus diisi.'
        ]);

        $admin = Admin::where('username', $request->username)->first();

        if (!$admin || $admin->password !== $request->password) {
            return back()->with('error', 'Username atau password salah.')
                        ->withInput();
        }

        session([
            'admin' => [
                'iduser' => $admin->iduser,
                'username' => $admin->username,
                'role' => $admin->role
            ]
        ]);

        return redirect('/admin');
    }

    public function logout()
    {
        session()->forget('admin');
        return redirect('/login');
    }
}
