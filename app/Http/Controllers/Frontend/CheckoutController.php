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

class CheckoutController extends Controller
{

    public function get_guest_cart($type = '')
    {
        $tok = bin2hex(random_bytes(10));
        if (Cart::where($type, '=', $tok)->first()) {
            $this->get_guest_cart($type);
        }
        return $tok;
    }
    public function index(Request $request)
    {
        if(\Auth::user()){
            if(isset($request->device_cart_id) && $request->device_cart_id){
                \App\Models\Cart::where('device_cart_id',$request->device_cart_id)->update(['user_id'=>\Auth::user()->id]);
            }
        }

        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        $request->merge(['user_id' =>  \Auth::user()->id]);
        $request->merge(['address_id' => $request->address_id]);
        $cart = $cart->get_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];
        if(!count($cart['cart_items'])){
            return redirect()->to('home')->with('error','Your cart is empty.');
        }
        $request->merge(['access_token' => \Auth::user()->user_access_token]);

        $addresses = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $addresses = $addresses->list_address($request);
        $addresses = $addresses->original;
        $addresses = $addresses['oData']->list ?? [];

        return view('frontend.checkout',compact('cart','addresses'));
        
    }
    public function submit_checkout(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['checkout_url' => route('user.checkout')]);
        $request->merge(['address_id' => $request->address_id]);

        $cart = $cart->payment_init($request);
        $data = $cart->original;
        return $data;
    }
    public function refresh_checkout(Request $request)
    {
        if(\Auth::user()){
            if(isset($request->device_cart_id) && $request->device_cart_id){
                \App\Models\Cart::where('device_cart_id',$request->device_cart_id)->update(['user_id'=>\Auth::user()->id]);
            }
        }

        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        $request->merge(['user_id' =>  \Auth::user()->id]);
        $request->merge(['address_id' =>  $request->address_id]);
        $cart = $cart->get_cart($request);
        $data = $cart->original;
        $cart = $data['oData'] ?? [];
        echo json_encode(['delivery_charge'=>config('global.default_currency_code')." ".$cart['delivery_charge'],'tax_amount'=>config('global.default_currency_code')." ".$cart['tax_amount'],'grand_total'=>config('global.default_currency_code')." ".$cart['grand_total']]);
         
    }
    public function success(Request $request)
    {
         $url = "https://api.paystack.co/transaction/verify/".$request->trxref;
         $ch = curl_init();

                        //set the url, number of POST vars, POST data
                        curl_setopt($ch, CURLOPT_URL, $url);
                        curl_setopt($ch, CURLOPT_HTTPHEADER, array(
                            "Authorization: Bearer ".config('paystack.secretKey'),
                            "Cache-Control: no-cache",
                        ));

                        //So that curl_exec returns the contents of the cURL; rather than echoing it
                        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

                        //execute post
                        $result = curl_exec($ch);
                        $result = json_decode($result);

                        
        
        $trandata = \App\Models\PaymentReport::where('transaction_id',$result->data->metadata->custom_fields[2]->value)->first();
        if($trandata->payment_for == 1)
        {
            $cart = new \App\Http\Controllers\Frontend\BookingController(app('firebase.database'),$request);
            $request->merge(['ref' => $result->data->metadata->custom_fields[2]->value??'']);
            $cart = $cart->quote_success($request);
            return  redirect()->route('user.doggy_success_view');
        }
        else if($trandata->payment_for == 2)
        {
            $cart = new \App\Http\Controllers\Frontend\DoggyPlayTimeController(app('firebase.database'),$request);
            $request->merge(['ref' => $result->data->metadata->custom_fields[2]->value??'']);
            $cart = $cart->doggy_success($request);
            return  redirect()->route('user.doggy_success_view');
        }
        else
        {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['invoice_id' => $result->data->metadata->custom_fields[2]->value??'']);

        $cart = $cart->place_order($request);
        $data = $cart->original;

        return view('frontend.success');
        }
    }
    public function update_cart(Request $request)
    {
        $cart = new \App\Http\Controllers\Api\v1\CartController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);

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
