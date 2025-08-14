<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Shipmentsell extends Model
{
    use HasFactory;
    protected $fillable = [
        'date',
        'bill_serial',
        'fruitandveg_name',
        'cost_price',
        'sell_price',
        'item_quantity',
        'customer_id',
        'customer_name',
        'fruit_id',
        'vendor_id',
        'shipment_id',
    ];


}

//  $table->string('date');
//             $table->string('fruitandveg_name');
//             $table->string('cost_price');
//             $table->string('sell_price');
//             $table->string('customer_name');
//             $table->string('item_quantity'); // price as string
//             $table->string('customer_id');
//             $table->string('fruit_id');
//             $table->string('vendor_id');
//             $table->string('shipment_id');