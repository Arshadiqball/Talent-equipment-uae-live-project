<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

use \App\Models\UserAdress;
use DB;


class MyAddressController extends Controller
{
    

    public function my_addresses(Request $request)
    {
        $data = [
            'title' => "My Addresses",
            'activeTab' => 'my_addresses',
            'view' => "frontend.account.sub-pages.my_addresses",
        ];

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
            'my_addresses' => $my_addresses,
        ]);
    }
    public function add_address(Request $request)
    {
        $data = [
            'title' => "Add Address",
            'activeTab' => 'my_addresses',
            'view' => "frontend.account.sub-pages.my_address_form",
        ];
        $address =  new UserAdress();
        $countries = \App\Models\CountryModel::select('id','name','prefix','dial_code')->orderBy('name','asc')->where('active', 1)->get();
        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'address' => $address,
            'countries'=>$countries
        ]);
    }
    public function edit_address (Request $request)
    {
        $states = [];
        $cities = [];
        $data = [
            'title' => "Edit Address",
            'activeTab' => 'my_addresses',
            'view' => "frontend.account.sub-pages.my_address_form",
        ];
        $id = $request->address_id;
        $address = UserAdress::find($id);
        if(!$address){
            $address =  new UserAdress();
        } else   {
           $states = \App\Models\States::select('id','name')->where(['deleted' => 0,'active'=>1,'country_id'=>$address->country_id])->get();
           $cities = \App\Models\Cities::select('id', 'name')->where(['deleted' => 0, 'active' => 1, 'state_id' => $address->state_id])->get();
        }

         $countries = \App\Models\CountryModel::select('id','name','prefix','dial_code')->orderBy('name','asc')->where('active', 1)->get();
        echo view('frontend.account.sub-pages.my_address_form', [
            'data' => $data,
            'address' => $address,
            'countries'=>$countries,
            'states'=>$states,
            'cities'=>$cities
        ]);
    }
    public function get_addresses(Request $request)
    {
        

            $user_address = UserAdress::where('id',$request->address_id)->first();
            if ($user_address) {
                $states = \App\Models\States::select('id','name')->where(['deleted' => 0,'active'=>1,'country_id'=>$user_address->country_id])->get();
                    $stlist = "<option value=''>Select</option>";
                    foreach($states as $ech) {
                        $selected ="";
                        if($ech->id == $user_address->state_id) {
                            $selected ="selected";
                        }
                        $stlist .= "<option value='".$ech->id."' ".$selected.">".$ech->name."</option>";
                    }
                    $cities = \App\Models\Cities::select('id', 'name')->where(['deleted' => 0, 'active' => 1, 'state_id' => $user_address->state_id])->get();
                    $clist = "<option value=''>Select</option>";
                    foreach($cities as $ech) {
                        $selected ="";
                        if($ech->id == $user_address->city_id) {
                            $selected ="selected";
                        }
                        $clist .= "<option value='".$ech->id."'  ".$selected.">".$ech->name."</option>";
                    }
                return ['success' => true, 'user_address'=>$user_address, 'message' => "Address fetched successfully.",'stlist'=>$stlist,'clist'=>$clist];

            } else {

                return ['success' => false, 'redirect_uri' => 'user_addresses', 'message' => "Address not found."];

            }

        
    }
    
    public function update_address(Request $request)
    {
        $address = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $request->merge(['is_default' => $request->is_default ? 1 : 0]);
        if($request->address_id){
            $request->merge(['address_id' => $request->address_id]);
            $address = $address->edit_address($request);
        }else{
            $address = $address->add_address($request);
        }
        $response = $address->original ?? [];
        $response['url'] = route('user.my_addresses');
        if($response['status'] == 1){
            $response['message'] = "Address saved successfully!";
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
    public function delete_address(Request $request)
    {
        $my_address = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        if($request->address_id){
            $request->merge(['address_id' => $request->address_id]);
            $my_address = $my_address->delete_address($request);
        }

        $response = $my_address->original ?? [];
        
        $response['url'] = route('user.my_addresses');

        if($response['status'] == 1){
            return $response;
        }
        if(isset($response['error'])){
            $response['message'] = $response['error']->first() ?? 'Unable to save the record.';
        }
        return $response;
    }
    public function set_default(Request $request)
    {
        $my_address = new \App\Http\Controllers\Api\v1\UsersController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        if($request->id){
        }
        $my_address = $my_address->set_default_address($request);
        $my_address = $my_address->original ?? [];
        $my_address['url'] = route('user.my_addresses');
        if($my_address['status'] == 1){
            return $my_address;
        }
        if(isset($my_address['error'])){
            $my_address['message'] = $my_address['error']->first() ?? 'Unable to save the record.';
        }
        return $my_address;
    }


    



}
