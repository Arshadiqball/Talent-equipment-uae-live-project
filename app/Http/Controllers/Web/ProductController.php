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
use App\Models\ProductModel;
use App\Models\User;
use App\Models\ProductLikes;


class ProductController extends Controller
{
	public function index(Request $request)
	{
		$page = "Products";
		$condition = array(
			'parent_id' =>0 
		);
		$industry = 0;

		if(isset($request->industry)) {
			$condition['industry_id']  = $request->industry;
			$industry =  $request->industry;
		}

		$categories = \App\Models\Categories::fetchActive($condition);
		unset($condition['parent_id']);
		$condition['child'] = 1;
        if(isset($request->category)) {
            $condition['parent_id'] = $request->category;
        }
		$Childcategories = \App\Models\Categories::fetchActive($condition);
        $allBrands = \App\Models\Brands::fetchActive();
        return view('web.products',compact('page','categories','Childcategories','industry','allBrands'));
	}

	public function loadProduct(Request $request)
	{
		$limit = ($request->limit)??10;
		$page = $request->page??1;
		$offset = ($page-1)*$limit;
		$where['deleted'] = 0;
        $where['product_status'] = 1;
        $filter['sort'] = $request->sort;
        $filter['search_text'] = $request->search_text;
        if(isset($request->category_id)) {
        	$filter['parent_category_id'] = $request->category_id;
        }
        if(isset($request->searchkey)) {
			$filter['search_text']  = $request->searchkey;			
		}
		if(isset($request->sub_category_id)) {			
			$filter['sub_category']  = $request->sub_category_id;			
		}
		if(isset($request->industry_id)) {
			$filter['industry_id']  = $request->industry_id;
			
		}    
        if(isset($request->brands)) {
            $filter['brands']  = $request->brands;
            
        }
        $filter['user_id'] = 0;
        if(\Auth::user()){
            $filter['user_id'] = \Auth::user()->id; 
        }   
        $products = ProductModel::products_list($where, $filter, $limit, $offset)->get();		
		$list = "";
        if($products->count() > 0) { 
    		foreach($products as $each)
    		{	
    			$list .= view('web.partials.product',['product'=>$each]) ;
    		}
        } else {
            $list = "<div class='noproduct-found'><img src='".asset('web_assets')."/assets/images/no-products-found.png'></div>";
        }
		return json_encode(['list'=>$list]);
	}
	public function details(Request $request)
	{
		$page = "Product Details";
		$details = [];
		$request->user_id = session('user_id');
		$user = [];
		if(\Auth::user()){
            $user = \Auth::user(); 
        }
        
        $det = ProductModel::where('slug',$request->slug)->get()->first();
        $product_id = $det->id;
        
        if(isset($request->product_variant_id)) {
        	$product_variant_id = $request->product_variant_id;
        } else {
        	$product_variant_id = $det->default_attribute_id;
        }

        $sattr = $request->sattr;
        $sattr = json_decode($request->sattr, true);
        $return_status = true;

        if (!$product_variant_id) {
            list($return_status, $product_attribute_id, $message) = ProductModel::get_product_attribute_id_from_attributes($sattr, $product_id);
            $product_variant_id = $product_attribute_id;
        }

        if (!$return_status) {
            $status = "0";
            $message = "Invalid data passed";
            return response()->json([
                'status' => "0",
                'message' => $message,
                'errors' => (object) $errors,
            ], 200);
        }

        list($status, $product, $message) = ProductModel::getProductVariant($product_id, $product_variant_id);

        if ($status && !empty($product)) { 
            $product = process_product_data_api($product);
            $product['is_liked'] = 0;
            if (!empty($user)){
                $is_liked = ProductLikes::where(['product_id' => $product['product_id'], 'user_id' => $user->id])->count();
                if ($is_liked) {
                    $product['is_liked'] = 1;
                }
            }
            $product['share_link'] = url("share/product/" . $product_id . "/" . $product['product_variant_id']);


            $product_selected_attributes = ProductModel::getProductVariantAttributes($product['product_variant_id']);

            $product_variations = [];
            $product_attributes = ProductModel::getProductAttributeVals([$product['product_id']]);
            foreach ($product_attributes as $attr_row) {
                if (array_key_exists($attr_row->attribute_id, $product_variations) === false) {
                    $product_variations[$attr_row->attribute_id] = [
                        'product_attribute_id' => $attr_row->product_attribute_id,
                        'attribute_id' => $attr_row->attribute_id,
                        'attribute_id' => $attr_row->attribute_id,
                        'attribute_type' => $attr_row->attribute_type,
                        'attribute_name' => $attr_row->attribute_name,
                        'attribute_values' => [],
                    ];
                    if ($attr_row->attribute_type === 'radio_button_group') {
                        $product_variations[$attr_row->attribute_id]['help_text_start'] = $attr_row->attribute_value_label;
                    }
                }
                if ($attr_row->attribute_type === 'radio_button_group') {
                    $product_variations[$attr_row->attribute_id]['help_text_end'] = $attr_row->attribute_value_label;
                }
                if (array_key_exists($attr_row->attribute_values_id, $product_variations[$attr_row->attribute_id]['attribute_values']) === false) {
                    $is_selected = 0;
                    if (array_key_exists($attr_row->attribute_id, $product_selected_attributes) && ($product_selected_attributes[$attr_row->attribute_id] == $attr_row->attribute_values_id)) {
                        $is_selected = 1;
                    }
                    $product_variations[$attr_row->attribute_id]['attribute_values'][$attr_row->attribute_values_id] = [
                        'attribute_value_id' => $attr_row->attribute_values_id,
                        'attribute_value_name' => $attr_row->attribute_values,
                        'product_attribute_id' => $attr_row->product_attribute_id,
                        'is_selected' => $is_selected,
                    ];
                    if ($attr_row->attribute_value_in == 2) {
                        $product_variations[$attr_row->attribute_id]['attribute_values'][$attr_row->attribute_values_id]['attribute_value_color'] = $attr_row->attribute_color;
                    }
                    if ($attr_row->attribute_type === 'radio_image') {
                        $t_image = $attr_row->attribute_value_image;

                        $product_variations[$attr_row->attribute_id]['attribute_values'][$attr_row->attribute_values_id]['attribute_value_image'] = $t_image;
                    }
                }
            }

            $product['product_variations'] = [];
            if (!empty($product_variations)) {
                $t_variations = array_values($product_variations);
                foreach ($t_variations as $k => $v) {
                    $t_variations[$k]['attribute_values'] = array_values($t_variations[$k]['attribute_values']);
                }
                $product["product_variations"] = $t_variations;
            }

        } else {
            $status = "0";
            $product = [];
            $message = "No details found.";
        }      
        return view('web.product_details',compact('page','product'));
	}

	 public function add_wishlist(Request $request)
    {
        if(\Auth::user()){
            $pro = new \App\Http\Controllers\Api\v1\ProductController(app('firebase.database'));
            $request->merge(['access_token' => \Auth::user()->user_access_token]);
            $request->merge(['user_id' => \Auth::user()->id]);
            $request->merge(['is_web' => '1']);
            $pro = $pro->product_like_dislike($request);
            
            $response = $pro->original ?? [];
            $response['url'] = '';
            if($response['status'] == 1){
                return $response;
            }
            if(isset($response['error'])){
                $response['message'] = $response['error']->first() ?? 'Unable to save the record.';
            }
            
        } else {
             $response['message'] = 'Session expired';
             $response['status'] = 0;
        }
        return $response;
    }
}