<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Cartera;
class Usuario extends Model
{
    protected $table = 'usuarios';
    protected $guarded = [];
    public function carteras()
    {
        return $this->belongsToMany(Cartera::class, 'usuarios_carteras', 'usuario_id', 'cartera_id')
            ->withPivot('rol');
    }
}
