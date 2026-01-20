<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

use \App\Models\UserAdress;
use DB;


class WishlistController extends Controller
{
    

    public function my_wishlist(Request $request)
    {
        $data = [
            'title' => "My Wishlist",
            'activeTab' => 'my_wishlist',
            'view' => "frontend.account.sub-pages.my_wishlist",
        ];

        $my_wishlist = new \App\Http\Controllers\Api\v1\ProductController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['page' => '1']);
        $request->merge(['limit' => '10000']);
        $request->merge(['is_web' => '1']);

        $my_wishlist = $my_wishlist->fav_list($request);
        $my_wishlist = $my_wishlist->original['oData']->list ?? [];

        return view('frontend.account.my_account_layout', [
            'data' => $data,
            'my_wishlist' => $my_wishlist,
        ]);
    }

    public function add_wishlist(Request $request)
    {
        $pro = new \App\Http\Controllers\Api\v1\ProductController(app('firebase.database'));
        $request->merge(['access_token' => \Auth::user()->user_access_token]);
        $request->merge(['user_id' => \Auth::user()->id]);
        $request->merge(['is_web' => '1']);
        $pro = $pro->product_like_dislike($request);
        
        $response = $pro->original ?? [];
        $response['url'] = route('user.my_wishlist');
        if($response['status'] == 1){
            return $response;
        }
        if(isset($response['error'])){
            $response['message'] = $response['error']->first() ?? 'Unable to save the record.';
        }
        return $response;
    }

}
