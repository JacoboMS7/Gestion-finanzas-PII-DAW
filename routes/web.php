<?php

use App\Http\Controllers\UsuarioControlador;
use Illuminate\Support\Facades\Route;
/**
 * TODO: login con recuerdame contraseña ¿y recordar credenciales?
 * TODO: barra lateral con controles y cambio de carteras
 * TODO: mostrar todos los movimientos paginado por mes y paginado de 10/10 o 20/20
 * TODO: programar movimientos permitiendo q sean periodicos
 * TODO: crear graficos (historico del mes, gastos necesarios, gastos mes a mes, tipo de gasto, etc)
 * TODO: gestion para roles de administrador(cambias o crear categorias de gasto)
 * TODO: crear usuario y o cartera
 * TODO: hacer un movimiento
 * TODO: transaccion a otra cartera
 * TODO: generar informe en pdf
 * TODO: validar campos de formularios
 * TODO: darle un nombre a la web
 * TODO: modo oscuro guardando cookie
 * TODO: diseño adaptable + estilos
 */
Route::get('/', [UsuarioControlador::class, "mostrarLogin"])->name("login.index");
Route::post('/', [UsuarioControlador::class, "iniciarSesion"])->name("login.submit");
//placeholder
Route::get('/exito', [UsuarioControlador::class, "mostrarExito"])->name("exito.index");