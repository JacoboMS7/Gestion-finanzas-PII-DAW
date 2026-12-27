<?php

use App\Http\Controllers\UsuarioControlador;
use Illuminate\Support\Facades\Route;

Route::get('/', [UsuarioControlador::class, "mostrarLogin"])->name("login.index");
Route::post('/', [UsuarioControlador::class, "iniciarSesion"])->name("login.submit");
//placeholder
Route::get('/exito', [UsuarioControlador::class, "mostrarExito"])->name("exito.index");