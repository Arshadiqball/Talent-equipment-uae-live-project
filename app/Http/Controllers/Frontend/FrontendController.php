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


class FrontendController extends Controller
{

    

	public function home_page(Request $request)
    {
        
        $page = "Homepage";

        return view('web.index',compact('page'));
    }
    
   

}
