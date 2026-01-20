<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MyPetsSharer extends Model
{
    use HasFactory;
    protected $table = "my_pets_sharers";
    protected $guarded = [];

     public function user(){
        return $this->belongsTo('App\Models\User', 'user_id', 'id');
    }

    public function pet(){
        return $this->belongsTo('App\Models\MyPets', 'pet_id', 'id');
    }
}
