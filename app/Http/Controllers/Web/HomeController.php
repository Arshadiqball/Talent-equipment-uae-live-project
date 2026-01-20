<?php

namespace App\Http\Controllers\Web;

use App\Article;
use App\ChefCms;
use App\Http\Controllers\api\ManageCouponController;
use App\Http\Controllers\Controller;
use App\Vacancy;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Detection\MobileDetect;


class HomeController extends Controller
{

    

	public function index(Request $request)
    {        
        $page = "Homepage";
        $industries = \App\Models\IndustryTypes::fetchActive();
        $brands  = \App\Models\Brands::fetchActive();
        $categories = \App\Models\Categories::getByIndustry();
        $industryBase = [];
        foreach ($categories as $key => $value) {
            $industryBase[$value->industry_id][] = $value;
        }
        $aboutcontent = \App\Models\Article::find(config('global.about_us_page_id'));
        $vissioncontent = \App\Models\Article::find(config('global.vision_mission_page_id'));
        $filter = array('active'=>1);
        $banners  = \App\Models\WebBannerModel::get_banners_list($filter,[])->get();
       
        return view('web.index',compact('page','industries','brands','industryBase','aboutcontent','vissioncontent','banners'));
    }
    public function aboutUs(Request $request)
    {
        
        $page = "About Us";
        $aboutcontent = \App\Models\Article::find(config('global.about_us_page_id'));
        $vissioncontent = \App\Models\Article::find(config('global.vision_mission_page_id'));
        return view('web.cms.about_us',compact('page','aboutcontent','vissioncontent'));
    }
    public function contactUs(Request $request)
    {
        
        $page = "Contact Us";
        return view('web.cms.contact_us',compact('page'));
    }
    public function submit_contact(Request $request)
    {
        $base = new \App\Http\Controllers\Api\v1\BaseController();
        $request->merge(['is_web' => '1']);
        $contact = $base->contact_us($request);
        $contact = $contact->original ?? '';
        return $contact;
    }
    public function divisions(Request $request)
    {        
        $page = 'Products';
        $industries = \App\Models\IndustryTypes::fetchActive();
        return view('web.divisions',compact('industries','page'));
    }
    public function termsConditions(Request $request)
    {
        
        $page = "Terms & Conditions";
        $aboutcontent = \App\Models\Article::find(config('global.terms_condition_page_id'));        
        return view('web.cms.terms_conditions',compact('page','aboutcontent'));
    }
    public function privacy(Request $request)
    {
        
        $page = "Privacy Policy";
        $aboutcontent = \App\Models\Article::find(config('global.privacu_policy_page_id'));
        
        return view('web.cms.privacy_policy',compact('page','aboutcontent'));
    }
    
   

}
