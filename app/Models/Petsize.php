<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Petsize extends Model
{
    use HasFactory;
    protected $table = "pet_sizes";
    protected $guarded = [];

}
