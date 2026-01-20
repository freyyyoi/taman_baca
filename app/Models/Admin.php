<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Admin extends Model
{
    protected $table = 'user';
    protected $primaryKey = 'iduser';
    protected $fillable = [
        'username',
        'password',
        'role'
    ];

    public $timestamps = false;
}
