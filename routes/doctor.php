<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Doctor\LoginController;
use App\Http\Controllers\Doctor\DashboardController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
 */




Route::get('doctor/login', [LoginController::class, 'login'])->name('doctor.login');
Route::get('doctor/login', [LoginController::class, 'login'])->name('doctor.d_login');
Route::post('doctor/check_login', [LoginController::class, 'check_login'])->name('doctor.check_login');
Route::post("profile_update", "App\Http\Controllers\admin\Doctor@store");


