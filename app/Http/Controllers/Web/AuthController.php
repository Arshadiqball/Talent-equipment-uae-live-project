<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Vacancy;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Detection\MobileDetect;
use Illuminate\Support\Facades\Auth;
use App\Models\CountryModel;
use Illuminate\Support\Facades\Crypt;
use App\Models\User;


class AuthController extends Controller
{

	public function login(Request $request)
    {
        
        $page = "Login / Register";
        \Session::forget('user_id');
        if (Auth::check() && auth()->user()->role == '2') {
            if($request->link){
                return redirect()->to($request->link);
            }
            return redirect()->route('home');
        }
        $countries = CountryModel::select('id','name','prefix','dial_code')->where('active', 1)->orderByRaw("(name = 'United Arab Emirates') DESC, name ASC")->get();
        return view('web.auth.login_register',compact('page','countries'));
    }
    public function logout(Request $request)
    {
        $user = auth()->user();
        session()->pull('is_' . auth()->user()->id . '_allowed');
        session()->pull('device_cart_id');
        \Session::put('device_cart_id','');
        Auth::logout();
        if ($user && $user->role == '2')
            return redirect()->route('auser_login')->with("fail", "You must be logged in to continue...");
        else
            return redirect("/")->with("fail", "You must be logged in to continue...");
    }
    function doLogin(Request $request)
    {
        $login = new \App\Http\Controllers\Api\v1\AuthController(app('firebase.database'),$request);
        $request->merge(['device_cart_id' => \Session::get('device_cart_id')]);
        $request->merge(['is_web' => 1]);

        $login_res  = $login->email_login($request);
        $login_res = $login_res->original;  
        if($login_res['status'] == 1 && isset($login_res['user']['id'])){
            $user = User::where('id',$login_res['user']['id'])->where('deleted', 0)->where(['role' => 2])->first();

            $cart = \App\Models\Cart::where(['user_id'=>$user->id])->first();
            $season_cart = null;
            if(\Session::get('device_cart_id')){
                $season_cart = \App\Models\Cart::where('device_cart_id',\Session::get('device_cart_id'))->first();
            }
            if($cart && !$season_cart){
                \Session::put('device_cart_id',$cart->device_cart_id);
            }

            Auth::login($user,$request->remember == 1);
        }

        return $login_res;
    }
    function doRegister(Request $request)
    {
        $register = new \App\Http\Controllers\Api\v1\AuthController(app('firebase.database'),$request);
        $register_res  = $register->signup($request);
        $register_res = $register_res->original;

        if($register_res['status'] == 1 && isset($register_res['user']['id'])){

            $redirect_url = route('otp',['token'=>Crypt::encryptString($register_res['user']['id']),'signup'=>true]);
            $register_res['redirect_url'] = $redirect_url;
            $register_res['user_id'] = $register_res['user']['id'];
        }

        return $register_res;
    }
    function otp(Request $request)
    {
        $page = "Verify OTP";
        if (\Session::get('user_id') == null && !\request()->has('token')) {
            return redirect(route('login'));
        }
        return view('web.auth.otp', compact('page'));
    }

    public function resendOtp(Request $request)
    {
        $login = new \App\Http\Controllers\Api\v1\AuthController(app('firebase.database'),$request);
        $request->merge(['is_web' => 1]);

        // otp for register
        if($request->signup){

            $login = new \App\Http\Controllers\Api\v1\AuthController(app('firebase.database'),$request);
            $request->merge(['is_web' => 1]);
            $request->merge(['user_id' => Crypt::decryptString($request->token)]);

            $resend_otp  = $login->resend_code($request);
            $resend_otp = $resend_otp->original;
            if($resend_otp['status'] == 1){
                $redirect_url = route('otp',['token'=>Crypt::encryptString($request->user_id),'signup'=>1]);
                return redirect($redirect_url)->with('success', $resend_otp['message']);
            }
            return redirect(route('login'));
        }
        
        // otp for forgot passowrd
        $resend_otp  = $login->forgot_password($request);
        $resend_otp = $resend_otp->original;
        if($resend_otp['status'] == 1){
            return redirect($resend_otp['oData']['redirect_url'])->with('success', $resend_otp['message']);
        }
        return redirect(route('login'));
        
    }
    public function verifyOtp(Request $request)
    {
        $code = $request->digit_1 . $request->digit_2 . $request->digit_3 . $request->digit_4;
        $request->merge(['otp' => $code]);
        $type= 'reset';

        if($request->signup){

            $login = new \App\Http\Controllers\Api\v1\AuthController(app('firebase.database'),$request);
            $request->merge(['is_web' => 1]);
            $request->merge(['otp' => $code]);
            $request->merge(['user_id' => $request->user_id]);


            $verify_otp  = $login->confirm_phone_code($request);
            $verify_otp = $verify_otp->original;
            if($verify_otp['status'] == 1 && isset($verify_otp['user']['id'])){
                $user = User::where('id',$verify_otp['user']['id'])->where('deleted', 0)->where(['role' => 2])->first();
                Auth::login($user,$request->remember == 1);
            }
            $verify_otp['redirect_url'] = route('home');

            return $verify_otp;

        }

        $message = trans('validation.invalid_otp');
        $user = User::where('password_reset_code', $request->token)->first();
        if ($user) {
            if ($request->otp == $user->password_reset_otp) {
                $token = $this->get_user_token('password_reset_code');
                $password_reset_time = gmdate('Y-m-d H:i:s');
                $otp = (string)get_otp();
                User::where("id", $user->id)->update(['password_reset_code' => $token, 'password_reset_time' => $password_reset_time, 'password_reset_otp' => $otp]);

                $redirect_url = route('reset-password',['token'=>$token,'email'=>$user->lemail]);
                $status = "1";
                $message = 'OTP is verified reset your password.';
                return response()->json(['success' => 1, 'type' => $type, 'msg' => $message,'red_url'=>$redirect_url]);

            } else {
                $message = trans('validation.invalid_otp');
            }
        } else {
            $message = trans('validation.invalid_otp');
        }
        return response()->json(['success' => '0', 'type' => $type, 'msg' => $message]);
    }

    public function get_user_token($type = '')
    {
        $tok = bin2hex(random_bytes(32));
        if (User::where($type, '=', $tok)->first()) {
            $this->get_user_token($type);
        }
        return $tok;
    }


}