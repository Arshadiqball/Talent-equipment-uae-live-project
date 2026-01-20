<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class SeatsMedium extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('doggy_play_time_dates', function (Blueprint $table) {
            $table->string('slote',600)->nullable();
            $table->integer('total_seats_medium')->default(0);
            $table->integer('total_seats_big')->default(0);
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('doggy_play_time_dates', function (Blueprint $table) {
            //
        });
    }
}
