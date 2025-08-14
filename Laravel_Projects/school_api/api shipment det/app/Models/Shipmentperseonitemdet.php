<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Shipmentperseonitemdet extends Model
{
    use HasFactory;
     protected $fillable = [
         'fruitandveg_name','cost_price','item_quantity','fruit_id','vendor_id','shipment_id',
    ];
}

// $table->id();
    //         $table->string('fruitandveg_name');
    //         $table->string('cost_price');
    //         $table->string('item_quantity'); // price as string
    //         $table->string('fruit_id');
    //         $table->string('vendor_id');
    //         $table->string('shipment_id');
    //         $table->timestamps();