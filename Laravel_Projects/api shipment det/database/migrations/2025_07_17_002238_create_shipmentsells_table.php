<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('shipmentsells', function (Blueprint $table) {
            $table->id();
            $table->string('date');                  // Bill date
            $table->string('bill_serial');           // Bill serial for grouping
            $table->string('fruitandveg_name');
            $table->string('cost_price');            // ✅ as string
            $table->string('sell_price');            // ✅ as string
            $table->string('item_quantity');
            $table->string('customer_id');           // ✅ string ID
            $table->string('customer_name');
            $table->string('fruit_id');
            $table->string('vendor_id');
            $table->string('shipment_id');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('shipmentsells');
    }
};
