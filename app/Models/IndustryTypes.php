<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use DB;

class IndustryTypes extends Model
{
    //
    protected $table = "industry_types";
    protected $primaryKey = "id";

    public $fillable = ['name','created_at','created_uid','updated_at','updated_uid','active','deleted','description','image','banner_image'];
    public static function sort_item($item=[]){
        if( !empty($item) ){
            DB::beginTransaction();
            try {
                    $i=0;
                    foreach( $item as $key ){
                        IndustryTypes::where('id', $key)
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
    public function getImageAttribute($value){
      return get_uploaded_image_url($value,'category_image_upload_dir','placeholder.png');
    }
    public function getBannerImageAttribute($value){
      return get_uploaded_image_url($value,'category_image_upload_dir','placeholder.png');
    }

    public static function fetchActive()
    {
        return \App\Models\IndustryTypes::where('deleted',0)->where('active',1)->orderBy('sort_order','asc')->get();
    }
}
