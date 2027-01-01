<?php

namespace App\Http\Controllers;

use App\Models\Usuario;
use Illuminate\Http\Request;

class CarteraControlador extends Controller
{
    public function devolverCarteras(Request $request)
    {
        $usuarioID = $request->session()->get('usuario_id');
        if (!$usuarioID) {
            return redirect()->route("login.index");
        }
        $usuario = Usuario::find($usuarioID);
        $carteras = $usuario->carteras;
        return view('informacionCartera', compact('carteras'));
    }
}
