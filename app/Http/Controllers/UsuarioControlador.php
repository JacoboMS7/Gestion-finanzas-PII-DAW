<?php

namespace App\Http\Controllers;

use App\Models\Usuario;
use Illuminate\Http\Request;

class UsuarioControlador extends Controller
{
    public function mostrarLogin()
    {
        return view("login");
    }
    public function iniciarSesion(Request $request)
    {
        $usuario = Usuario::where("email", $request->email)->where("password", $request->contrasena)->first();
        if (!$usuario) {
            return redirect()->route("login.index");
        } else {
            return redirect()->route("exito.index");
        }
    }
    public function mostrarExito()
    {
        return view("exito");
    }
}
