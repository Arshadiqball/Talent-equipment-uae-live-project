<?php

namespace App\Http\Controllers\Frontend;

use App\Article;
use App\ChefCms;
use App\Http\Controllers\api\ManageCouponController;
use App\Http\Controllers\Controller;
use App\Vacancy;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Detection\MobileDetect;
use App\UserAddressModel;
use App\Models\Categories;
use App\Models\Cart;

class CartController extends Controller
{

    public function get_guest_cart($type = '')
    {
        $tok = bin2hex(random_bytes(10));
        if (Cart::where($type, '=', $tok)->first()) {
            $this->get_guest_cart($type);
        }
        return $tok;
    }

    public function cart_count(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        if(\Auth::user()){
            if(isset($request->device_cart_id) && $request->device_cart_id){
                \App\Models\Cart::where('device_cart_id',$request->device_cart_id)->update(['user_id'=>\Auth::user()->id]);
            }
            $request->merge(['user_id' =>  \Auth::user()->id]);
        }
        $cart = $cart->get_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];
        $data['oData'] = (string)count($cart['cart_items']);
        return $data;

    }
    public function cart(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        // if(!$request->device_cart_id){
        //     if(!\Session::get('device_cart_id')){
        //         $device_cart_id = $this->get_guest_cart('device_cart_id');
        //         \Session::put('device_cart_id',$device_cart_id);
        //     }
        //     $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        // }
        if(\Auth::user()){
            if(isset($request->device_cart_id) && $request->device_cart_id){
                \App\Models\Cart::where('device_cart_id',$request->device_cart_id)->update(['user_id'=>\Auth::user()->id]);
            }
            $request->merge(['user_id' =>  \Auth::user()->id]);
        }

        $cart = $cart->get_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];
        
        return view('frontend.cart',compact('cart'));
        
    }
    public function add_to_cart(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        // if(!$request->device_cart_id){
        if(!\Session::get('device_cart_id')){
            $device_cart_id = $this->get_guest_cart('device_cart_id');
            \Session::put('device_cart_id',$device_cart_id);
        }
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        // }
        if(\Auth::user()){
            // $request->merge(['access_token' => \Auth::user()->user_access_token]);
        }


        $cart = $cart->add_to_cart($request);
        $data = $cart->original;
        return $data;
    }
    public function update_cart(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);

        if(\Auth::user()){
            $request->merge(['user_id' => \Auth::user()->id]);
        }

        $cart = $cart->update_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];

        $cart_items = view('frontend.partials.cart.cart_items',compact('cart'))->render();
        $cart_summary = view('frontend.partials.cart.cart_summary',compact('cart'))->render();
        $data['cart_items'] = $cart_items;
        $data['cart_summary'] = $cart_summary;

        return $data;
    }
    public function remove_cart(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        $request->merge(['cart_id' => $request->cart_id]);

        if(\Auth::user()){
            $request->merge(['user_id' => \Auth::user()->id]);
            
        }

        $cart = $cart->delete_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];

        $cart_items = view('frontend.partials.cart.cart_items',compact('cart'))->render();
        $cart_summary = view('frontend.partials.cart.cart_summary',compact('cart'))->render();
        $data['cart_items'] = $cart_items;
        $data['cart_summary'] = $cart_summary;
        
        return $data;
        
        
    }

}
