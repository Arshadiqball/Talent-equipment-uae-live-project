<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use DB;
use App\Models\CountryModel;

use App\Models\OrderModel;
use App\Models\MyPets;
use App\Models\ServiceQuotes;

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

        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'user' => $user,
            'my_orders' => $my_orders_count ?? 0,
            'my_pets' => $my_pets_count ?? 0,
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
       
        $data = [
            'title' => "Change Mobile",
            'activeTab' => 'change_mobile',
            'view' => "frontend.account.sub-pages.change_mobile",
        ];
        $user = auth()->user();
        $countries = CountryModel::select('id','name','prefix','dial_code')->where('active', 1)->orderByRaw("(name = 'United Arab Emirates') DESC, name ASC")->get();
        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'user' => $user,
            'countries' => $countries,
        ]);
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
        
        $request->merge(['mobile' => $request->phone]);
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
    public function order_details(Request $request,$id)
    {
        $my_order = new \App\Http\Controllers\Api\v1\OrderController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['order_id' => $id]);

        $my_order = $my_order->my_order_details($request);
        $my_order = $my_order->original['oData'] ?? [];
        if(!$my_order){
            return redirect()->route('user.my_orders');
        }

        return view('frontend.account.order_details', [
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


}
