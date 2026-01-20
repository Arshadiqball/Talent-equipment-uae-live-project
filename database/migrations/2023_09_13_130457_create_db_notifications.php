<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDbNotifications extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('db_notifications', function (Blueprint $table) {
            $table->id();
            $table->text('type')->nullable();
            $table->text('notifiable_type')->nullable();
            $table->integer('notifiable_id')->default(0);
            $table->string('related_to')->nullable();
            $table->text('data')->nullable();
            $table->dateTime('read_at')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('db_notifications');
    }
}
