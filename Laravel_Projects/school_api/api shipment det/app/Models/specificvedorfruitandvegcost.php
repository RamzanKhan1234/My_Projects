<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class specificvedorfruitandvegcost extends Model
{
    use HasFactory;
    protected $fillable = [
         'vendor_name','fruitandveg_name','fruitveg_costprice','fruitveg_id','vendor_id'
    ];
}
