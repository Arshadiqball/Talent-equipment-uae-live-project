<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Web\AuthController;
use App\Http\Controllers\Web\HomeController;
use App\Http\Controllers\Web\DashboardController;
use App\Http\Controllers\Web\MyAddressController;
use App\Http\Controllers\Web\LoginController;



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

Route::get('/', 'App\Http\Controllers\Web\HomeController@index')->name('home');
Route::get('/about_us', 'App\Http\Controllers\Web\HomeController@aboutUs')->name('about_us');
Route::get('/contact_us', 'App\Http\Controllers\Web\HomeController@contactUs')->name('contact_us');
Route::post('submit_contact', [HomeController::class, 'submit_contact'])->name('submit_contact');

Route::get('/terms_conditions', 'App\Http\Controllers\Web\HomeController@termsConditions')->name('terms_conditions');
Route::get('/privacy_policy', 'App\Http\Controllers\Web\HomeController@privacy')->name('privacy_policy');


Route::get('login_register', [AuthController::class, 'login'])->name('user_login');
Route::post('login', [AuthController::class, 'doLogin'])->name('ajax.login');
Route::get('login', [AuthController::class, 'login'])->name('auser_login');
Route::get('register', [AuthController::class, 'register'])->name('register');
Route::post('register', [AuthController::class, 'doRegister'])->name('ajax.register');
Route::get('otp', [AuthController::class, 'otp'])->name('otp');
Route::post('otp', [AuthController::class, 'verifyOtp'])->name('verify-otp');
Route::get('resend', [AuthController::class, 'resendOtp'])->name('otp.resend');
Route::get('logout', [AuthController::class, 'logout'])->name('logout');


Route::get('/divisions', 'App\Http\Controllers\Web\HomeController@divisions')->name('divisions');
Route::get('/products', 'App\Http\Controllers\Web\ProductController@index')->name('products');
Route::post('/load_product', 'App\Http\Controllers\Web\ProductController@loadProduct')->name('load_product');
Route::get('/product_details/{slug}', 'App\Http\Controllers\Web\ProductController@details')->name('product_details');

Route::post('/add_to_cart', 'App\Http\Controllers\Web\CartController@add_to_cart')->name('add_to_cart'); 
Route::get('/cart_count', 'App\Http\Controllers\Web\CartController@cart_count')->name('cart_count');
Route::get('update_cart', 'App\Http\Controllers\Web\CartController@update_cart')->name('update_cart');
Route::get('remove_cart', 'App\Http\Controllers\Web\CartController@remove_cart')->name('remove_cart');

Route::get("reset-password", [LoginController::class, 'ForgotPasswordPage'])->name('reset-password');
Route::put("reset_password", [LoginController::class, 'ForgotPasswordUpdate'])->name('reset_password');

Route::get('cart', 'App\Http\Controllers\Web\CartController@index')->name('cart');

Route::name('user.')->middleware(['is-user'])->group(function () {
	// my ecoomerce orders of my pets pproducts
    Route::get('my_orders', [DashboardController::class, 'my_orders'])->name('my_orders');
    Route::post('order_details', [DashboardController::class, 'order_details'])->name('order_details');
    Route::post('cancel_order', [DashboardController::class, 'cancel_order'])->name('cancel_order');

     Route::get('add_address', [DashboardController::class, 'saveaddress'])->name('add_address');

//my address book
    Route::get('my_addresses', [MyAddressController::class, 'my_addresses'])->name('my_addresses');
   // Route::get('add_address', [MyAddressController::class, 'add_address'])->name('add_address');
    Route::post('edit_address', [MyAddressController::class, 'edit_address'])->name('edit_address');
    Route::post('update_address', [MyAddressController::class, 'update_address'])->name('update_address');
    Route::post('delete_address', [MyAddressController::class, 'delete_address'])->name('delete_address');
    Route::post('set_default', [MyAddressController::class, 'set_default'])->name('set_default');
    Route::post('get_addresses', [MyAddressController::class, 'get_addresses'])->name('get_addresses');

    //my wishlist
    Route::get('my_wishlist', [WishlistController::class, 'my_wishlist'])->name('my_wishlist');
    Route::post('wishlist/add', [WishlistController::class, 'add_wishlist'])->name('add_wishlist');
    Route::post('wishlist/remove', [WishlistController::class, 'remove_wishlist'])->name('remove_wishlist');

    // dashboards
    Route::post('logout', [LoginController::class, 'logout'])->name('logout');
    Route::get('my_account', [DashboardController::class, 'my_account'])->name('my_account');
    Route::get('my_profile', [DashboardController::class, 'my_profile'])->name('my_profile');
    Route::post('my_profile_update', [DashboardController::class, 'my_profile_update'])->name('my_profile_update');
    Route::match(array('GET', 'POST'), 'change_user_password', [DashboardController::class, 'change_user_password'])->name('change_user_password');
    Route::post('change-password', [DashboardController::class, 'changePasswordSave'])->name('password_save');

    Route::post('change_mobile', [DashboardController::class, 'change_mobile'])->name('change_mobile');
    Route::post('change_mobile_update', [DashboardController::class, 'change_mobile_update'])->name('change_mobile_update');
    Route::post('add_wishlist', 'App\Http\Controllers\Web\ProductController@add_wishlist')->name('add_wishlist');

    Route::get('checkout', 'App\Http\Controllers\Web\CartController@checkout')->name('checkout');
    Route::post('submit_checkout', 'App\Http\Controllers\Web\CartController@Submitcheckout')->name('submit_checkout');
    Route::get('success', 'App\Http\Controllers\Web\CartController@orderSuccess')->name('success');
    

    });






