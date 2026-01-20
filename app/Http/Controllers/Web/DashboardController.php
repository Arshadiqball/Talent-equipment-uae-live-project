<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use DB;
use App\Models\CountryModel;

use App\Models\OrderModel;
use App\Models\MyPets;
use App\Models\User;
use App\Models\ServiceQuotes;
use App\Models\OrderProductsModel;
use App\Models\OrderStatusHistroy;
use Hash;

class DashboardController extends Controller
{
    public function my_account(Request $request)
    {
        $data = [
            'title' => "Dashboard",
            'activeTab' => 'dashboard',
            'view' => "frontend.account.sub-pages.dashboard",
        ];

        $user = auth()->user();
        $user_id = $user->id;

        $my_orders_count = OrderModel::where('user_id', $user_id)->count();
        $my_pets_count = MyPets::where(['user_id'=>$user_id,'deleted'=>0])
            ->orderBy('id','desc')
            ->orWhereHas('pets_sharers', function($Query) use($user_id) {
                return $Query->where('user_id', $user_id)
                ->whereHas('pet', function($Query) use($user_id) {
                    return $Query->where(['deleted'=>0]);
                });
            }) ->count();
        $my_bookings_count = ServiceQuotes::where('user_id', $user_id)->count();
        $countries = CountryModel::select('id','name','prefix','dial_code')->where('active', 1)->orderByRaw("(name = 'United Arab Emirates') DESC, name ASC")->get();


        $my_wishlist = new \App\Http\Controllers\Api\v1\ProductController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        
        $my_wishlist = $my_wishlist->fav_list($request);
        $my_wishlist = $my_wishlist->original['oData']->list ?? [];


        $my_orders = new \App\Http\Controllers\Api\v1\OrderController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        $my_orders = $my_orders->my_orders($request);
        $my_orders = $my_orders->original['oData']->list ?? [];


        $pending_orders = new \App\Http\Controllers\Api\v1\OrderController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '6']);
        $request->merge(['is_web' => '1']);
        $request->merge(['status' => '0']);

        $pending_orders = $pending_orders->my_orders($request);
        $pending_orders = $pending_orders->original['oData']->list ?? [];


        $my_addresses = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        $my_addresses = $my_addresses->list_address($request);
        $my_addresses = $my_addresses->original['oData']->list ?? [];

        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'user' => $user,
            'countries'=>$countries,
            'orders_count' => $my_orders_count ?? 0,
            'my_orders' => $my_orders ?? 0,
            'pending_orders' => $pending_orders ?? 0,
            'my_addresses' => $my_addresses ?? 0,
            'my_pets' => $my_pets_count ?? 0,
            'my_wishlist'=>$my_wishlist,
            'my_bookings' => $my_bookings_count ?? 0,
        ]);
    }
    public function my_profile(Request $request)
    {
        $data = [
            'title' => "Account Details",
            'activeTab' => 'my_profile',
            'view' => "frontend.account.sub-pages.my_profile",
        ];
        $user = auth()->user();
        $countries = CountryModel::select('id','name','prefix','dial_code')->where('active', 1)->orderByRaw("(name = 'United Arab Emirates') DESC, name ASC")->get();
        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'user' => $user,
            'countries' => $countries,
        ]);
    }
    public function change_mobile(Request $request)
    {
        $status = 0;
         $errors = [];
         $check = User::where('dial_code',$request->dial_code)->where('phone',$request->phone)->first();
         if($check)
         {
             $status = 0;
             $message = "Phone number already exist";
         }
         else
         {
             $status = 1;
             $message = "OTP send to your mobile number";
             
             $user = User::find(\Auth::user()->id);
             $user->user_phone_otp = (string) get_otp();
             $user->temp_dial_code = $request->dial_code;
             $user->temp_mobile = $request->phone;
             $user->save();

         }

        return response()->json(['status' => $status, 'errors' => $errors, 'message' => $message], 200);

    }
    public function my_profile_update(Request $request)
    {
        $my_profile = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        
        if($request->phone){
            
            $request->merge(['mobile' => $request->phone]);
            $my_profile = new \App\Http\Controllers\Api\v1\ChangeMobileController(app('firebase.database'));
            $my_profile = $my_profile->get_mobile_otp($request);
        }else{
            $my_profile = $my_profile->update_user_profile($request);
        }
        $my_profile = $my_profile->original ?? [];
        
        if($my_profile['status'] == '1'){
        }
        if(isset($my_profile['errors']) && count($my_profile['errors']) > 0 ){
            $my_profile['message'] =  $my_profile['errors']->first();
        }
        return $my_profile;
    }
     public function change_mobile_update(Request $request)
    {
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $code = $request->digit_1 . $request->digit_2 . $request->digit_3 . $request->digit_4;
        $request->merge(['otp' => $code]);
        $my_profile = new \App\Http\Controllers\Api\v1\ChangeMobileController(app('firebase.database'));
        $my_profile = $my_profile->change_mobile($request);
        $my_profile = $my_profile->original ?? [];
        
        if($my_profile['status'] == '1'){
        }
        if(isset($my_profile['errors']) && count($my_profile['errors']) > 0 ){
            $my_profile['message'] =  $my_profile['errors']->first();
        }
        return $my_profile;
    }
    public function my_orders(Request $request)
    {
        $data = [
            'title' => "My Orders",
            'activeTab' => 'my_orders',
            'view' => "frontend.account.sub-pages.my_orders",
        ];

        $my_orders = auth()->user();

        $my_orders = new \App\Http\Controllers\Api\v1\OrderController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        $my_orders = $my_orders->my_orders($request);
        $my_orders = $my_orders->original['oData']->list ?? [];

        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'my_orders' => $my_orders,
        ]);
    }
    public function order_details(Request $request)
    {
        $my_order = new \App\Http\Controllers\Api\v1\OrderController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['order_id' => $request->order_id]);

        $my_order = $my_order->my_order_details($request);
        $my_order = $my_order->original['oData'] ?? [];
        if(!$my_order){
            return redirect()->route('user.my_orders');
        }

        echo view('frontend.account.order_details', [
            'my_order' => $my_order,
            'address' => $my_order->address,
        ]);
    }

    public function my_pets(Request $request)
    {
        $data = [
            'title' => "My Pets",
            'activeTab' => 'my_pets',
            'view' => "frontend.account.sub-pages.my_pets",
        ];

        $my_pets = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        $my_pets = $my_pets->my_pets($request);
        $my_pets = $my_pets->original['oData'] ?? [];

        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'my_pets' => $my_pets,
        ]);
    }
    public function saveaddress(Request $request)
    {
        $address = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['is_default' => $request->is_default ? 1 : 0]);
        if($request->id){
            $request->merge(['address_id' => $request->id]);
            $address = $address->edit_address($request);
        }else{
            $address = $address->add_address($request);
        }
        $response = $address->original ?? [];
        $response['url'] = route('user.my_addresses');
        if($response['status'] == 1){
            if(isset($response['oData']->list)){
                $addresses = ($response['oData']->list);
                $addresses_view = view('web.partials.load_address',compact('addresses'))->render();
                $response['addresses_view'] = $addresses_view;
            }

            return $response;
        }
        if(isset($response['error'])){
            $response['message'] = $response['error']->first() ?? 'Unable to save the record.';
        }

        return $response;
    }
    public function change_user_password(Request $request)
    {
        if ($request->isMethod('post')) {
            $status = "0";
            $message = "";
            $errors = [];
            $validator = Validator::make($request->all(),
                [
                    'password' => 'required',
                    'oldpassword' => 'required',
                ],
                [
                    'password.required' => 'password required',
                    'oldpassword' => 'User ID required',
                ]
            );
            if ($validator->fails()) {
                $status = "0";
                $message = "Validation error occured";
                $errors = $validator->messages();
            } else {

                    $new_pswd = $request->password;
                    $user_id  = \Auth::user()->id;
                    $user = User::where(['id'=>$user_id])->first();

                    if (Hash::check($request->oldpassword, $user->password)) { 
                      if(User::update_password($user_id,$new_pswd)){
                        $status = 1;
                        $message = "Password successfully changed";
                        $errors = '';
                    }else{
                        $status = 0;
                        $message = "Unable to change password. Please try again later";
                        $errors = '';
                    }
                    }
                    else
                    {
                         $status = 0;
                         $message = "Invalid Current password";
                         $errors = '';
                    }
                    

                    
                

            }
            echo json_encode(['status' => $status, 'message' => $message, 'errors' => $errors]);die();
        }
        
    }

    public function cancel_order(REQUEST $request)
    {
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];

        $validator = Validator::make($request->all(), [
            'order_id' => 'required',
        ]);

        if ($validator->fails()) {
            $status = "0";
            $message = "Validation error occured";
            $errors = $validator->messages();
        } else {

            $user_id = \Auth::user()->id;
            $order = OrderModel::with(['products'])->where('user_id', $user_id)->where('order_id', $request->order_id)->first();

            if ($order) {
                
                if ($order->status == config("global.order_status_pending")) {
                    $amount_to_credit = $order->grand_total;
                    $w_data = [
                        'user_id' => $user_id,
                        'wallet_amount' => $amount_to_credit,
                        'pay_type' => 'credited',
                        'description' => 'Order Cancelled',
                    ];
                    if (wallet_history($w_data)) {
                        $users = User::find($user_id);
                        $users->wallet_amount = $users->wallet_amount + $amount_to_credit;
                        $users->save();
                        $c_st = config("global.order_status_cancelled");
                        OrderModel::where('order_id', $request->order_id)->update(['status' => $c_st]);
                        OrderProductsModel::where('order_id', $request->order_id)->update(['order_status' => $c_st]);
                        $status = "1";
                        $message = "Your order has been cancelled successfully.";

                        $order_history =  new OrderStatusHistroy();
                        $order_history->order_id  = $request->order_id;
                        $order_history->order_status = $c_st;
                        $order_history->created_at = gmdate('Y-m-d H:i:s');
                        $order_history->updated_at = gmdate('Y-m-d H:i:s');
                        $order_history->save();
                        if( config('global.server_mode') == 'local'){
                            \Artisan::call('send_status_nottification:order '.$request->order_id);
                        }else{
                            exec("php ".base_path()."/artisan send_status_nottification:order ".$request->order_id." > /dev/null 2>&1 & ");  
                        }

                    } else {
                        $status = "0";
                        $message = "Something went wrong!! Try again";
                    }

                } else {
                    $status = "0";
                    $message = "You can't cancel this order";
                }

            } else {
                $status = "0";
                $message = "No order found";
            }
        }
        return response()->json(['status' => $status, 'errors' => (object)$errors, 'message' => $message, 'oData' => (object)$o_data], 200);
    }


}
