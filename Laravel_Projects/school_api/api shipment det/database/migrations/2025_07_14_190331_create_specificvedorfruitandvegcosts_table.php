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
        Schema::create('specificvedorfruitandvegcosts', function (Blueprint $table) {
            $table->id();
            $table->string('vendor_name');
            $table->string('fruitandveg_name');
            $table->string('fruitveg_costprice');
            $table->string('fruitveg_id');
            $table->string('vendor_id');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('specificvedorfruitandvegcosts');
    }
};
