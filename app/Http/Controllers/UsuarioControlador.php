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
            $request->session()->put('usuario_id', $usuario->id);
            return redirect()->route("panel.index");
        }
    }
}
