<?php

namespace App\Http\Controllers;

use App\Models\Usuario;
use Illuminate\Http\Request;
use App\Models\Cartera;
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
        $primeraCartera = $carteras->first();
        if ($primeraCartera) {
            return redirect()->route('carteras.movimientos', $primeraCartera);
        }
        return view('informacionCartera', compact('carteras'));
    }
    public function informacionPaginada(Request $request, Cartera $cartera)
    {
        $usuarioID = $request->session()->get('usuario_id');
        if (!$usuarioID) {
            return redirect()->route('login.index');
        }
        $usuario = Usuario::find($usuarioID);
        $carteras = $usuario->carteras;
        $movimientos = $cartera->movimientos()->orderBy('fecha_creacion', 'desc')->paginate(20);
        return view('informacionCartera', compact('carteras', 'cartera', 'movimientos'));
    }
}
