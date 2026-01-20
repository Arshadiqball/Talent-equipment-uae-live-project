<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use DB;

class Categories extends Model
{
    //
    protected $table = "category";
    protected $primaryKey = "id";

    protected $guarded = [];  

    public function getBannerImageAttribute($value)
    {
        if($value)
        {
            // return get_uploaded_image_url($value,'banner_image_upload_dir');
            return asset($value);
        }
        else
        {
            return '';
        }
    }
    public function getImageAttribute($value)
    {
        if($value)
        {
            
            return get_uploaded_image_url($value,'category_image_upload_dir','placeholder.png');
        }
        else
        {
            return '';
        }
    }

    public function children() {
        return $this->hasMany('App\Models\Categories', 'parent_id', 'id'); 
    }

    public static function sort_item($item=[]){
        if( !empty($item) ){
            DB::beginTransaction();
            try {
                    $i=0;
                    foreach( $item as $key ){
                        Categories::where('id', $key)
                            ->update(['sort_order' => $i]);
                        $i++;
                    }
                    DB::commit();
                return 1;
            } catch (\Exception $e) {
                DB::rollback();
                return 0;
            }
        }else{
            return 0;
        }
    }

    public static function fetchActive($condition,$limit='')
    {
        $list =   \App\Models\Categories::where('category.deleted',0)
        ->join('category_industry','category_industry.category_id','category.id');
        if(isset($condition['parent_id'])) {
            $list =  $list ->where('category.parent_id',$condition['parent_id']);
        }
        if(isset($condition['child']) && $condition['child']==1) {
            $list =  $list ->where('category.parent_id','>',0);
        }
        
        if(isset($condition['industry_id'])) {
            $list =  $list ->where('category_industry.industry_id',$condition['industry_id']);
        }
        if($limit !='') {
            $list =  $list ->limit($limit);
        }
       return $list =  $list ->where('category.active',1)->select('category.*')->orderBy('category.sort_order','asc')->get();
    }

    public static function getByIndustry()
    {
        return $list =   \App\Models\Categories::where('category.deleted',0)
        ->where('category.parent_id',0)
        ->join('category_industry','category_industry.category_id','category.id')->orderBy('category_industry.industry_id','asc')->get();
    }


}
