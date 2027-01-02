<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Movimiento;

class Cartera extends Model
{
    protected $table = 'carteras';
    protected $guarded = [];
    public function movimientos()
    {
        return $this->hasMany(Movimiento::class);
    }
}
