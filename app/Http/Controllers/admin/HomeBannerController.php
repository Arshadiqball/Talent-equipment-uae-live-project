<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\WebBannerModel;
use Illuminate\Http\Request;
use Validator;
use App\Models\BannerModel;

class HomeBannerController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $page_heading = "App Home Banners";
        $banner_type = 1;
        $list = BannerModel::select('app_banners.*','app_banners_img.image','app_banners_img.banner_title')
        ->join('app_banners_img','app_banners_img.banner_id','app_banners.id')
        ->where('banner_type',$banner_type)->where('page_type',10)
        ->get();

        return view("admin.banner.home_banner", compact("page_heading", "list","banner_type"));
    }
    public function web_banner()
    {
      $page_heading = "Web Home Banner";
      $banner_type = 2;
      $list = BannerModel::select('app_banners.*')

      ->where('banner_type',$banner_type)->where('page_type',10)->get()->first();

      return view("admin.banner.web_home_banner", compact("page_heading", "list","banner_type"));
    }
    public function store(Request $request)
    {
        if ($request->isMethod('post')) {
            $status = "0";
            $message = "";
            $errors = [];

            $validator = Validator::make($request->all(),
                [

                    'banner' => 'image',
                ],
                [
                    // 'banner_title.required' => 'Title required',
                    'banner.required' => 'Banner required',
                    'banner.image' => 'should be in image format (.jpg,.jpeg,.png)',
                ]
            );
            if ($validator->fails()) {
                $status = "0";
                $message = "Validation error occured";
                $errors = $validator->messages();
            } else {

                $ins['active'] = $request->active;
                $ins['banner_title'] = $request->banner_title??'';
                $ins['banner_type'] = $request->banner_type;
                $ins['page_type'] = 10;

                $count = BannerModel::where(['page_type'=>$request->page_type,'banner_type'=>$request->banner_type])
                ->where('page_type','!=',$request->id)->get()->count();
                if($count>= 1)
                {
                   $status = "0";
                   $message = "Already exist";
                   $errors['page_type'] = "Already exist";
                }
                else
                {
                $banners = $request->file("banners");
                $banner_images = [];
                // if ($banners) {
                // foreach ($banners as $ikey => $img) {
                //    $response = image_save($img,config('global.banner_image_upload_dir'));
                //     if($response['status']){
                //         $banner_images[] = $response['link'];
                //     }
                // }
                // }


                if(isset($request->id) && $request->id > 0 ) {
                      $bannerimage = BannerModel::find($request->id)->banner_image;
                      if(!empty($ins['banner_image']))
                      {
                       $ins['banner_image'] = $ins['banner_image'].", ".$bannerimage;
                      }
                      BannerModel::where('id',$request->id)->update($ins);
                      $status = "1";
                      $message = "Banner Updated";
                      $id =  $request->id;
                }
                else  {
                    $ins['created_at'] = gmdate('Y-m-d H:i:s');
                    $ins['created_by'] = session("user_id");
                    $id = BannerModel::insertGetId($ins);
                    $status = "1";
                    $message = "Banner created";
                    $errors = '';
                }
                if($status == "1") {
                    for($i=1;$i<=$request->imgs_counter;$i++) {
                      $img= $request->file("banners".$i);
                       $obj = new \App\Models\BannerImage();
                      $response = image_save($img,config('global.banner_image_upload_dir'));
                       if($response['status']){
                          $obj->image =  $response['link'];

                       }
                        $obj->banner_title = $request->{'title'.$i};

                       $obj->banner_id = $id;
                       $obj->save();
                    }
                }
                }
            }
            echo json_encode(['status' => $status, 'message' => $message, 'errors' => $errors]);die();
        } else {
            $page_heading = "Create App Inner Banner";
            $banner_type = 1;
            $type= "";
            $banner= null;
            $images  = [];
            if(isset($request->id)) {
                $banner = BannerModel::find($request->id);
                $images = $banner->banner_image;
                $images = explode(", ",$images);
                $type= $banner->page_type;
            }
            return view('admin.banner.create', compact('page_heading','banner_type','banner','type','images'));
        }

    }

    public function webstore(Request $request)
    {
        if ($request->isMethod('post')) {
            $status = "0";
            $message = "";
            $errors = [];

            $validator = Validator::make($request->all(),
                [

                    'banner' => 'image',
                ],
                [
                    // 'banner_title.required' => 'Title required',
                    'banner.required' => 'Banner required',
                    'banner.image' => 'should be in image format (.jpg,.jpeg,.png)',
                ]
            );
            if ($validator->fails()) {
                $status = "0";
                $message = "Validation error occured";
                $errors = $validator->messages();
            } else {

                $ins['active'] = $request->active;
                $ins['banner_title'] = $request->title??'';
                $ins['sub_title'] = $request->sub_title??'';
                $ins['banner_type'] = $request->banner_type;
                $ins['page_type'] = 10;

                $count = BannerModel::where(['page_type'=>$request->page_type,'banner_type'=>$request->banner_type])
                ->where('page_type','!=',$request->id)->get()->count();
                if($count>= 1)
                {
                   $status = "0";
                   $message = "Already exist";
                   $errors['page_type'] = "Already exist";
                }
                else
                {
                $banners = $request->file("banners");
                $banner_images = [];
                if ($banners) {

                   $response = image_save($request->file("banners"),config('global.banner_image_upload_dir'));
                    if($response['status']){
                      $ins['banner_image'] = $response['link'];
                    }

                }


                if(isset($request->id) && $request->id > 0 ) {


                      BannerModel::where('id',$request->id)->update($ins);
                      $status = "1";
                      $message = "Banner Updated";
                      $id =  $request->id;
                }
                else  {
                    $ins['created_at'] = gmdate('Y-m-d H:i:s');
                    $ins['created_by'] = session("user_id");
                    $id = BannerModel::insertGetId($ins);
                    $status = "1";
                    $message = "Banner created";
                    $errors = '';
                }
                // if($status == "1") {
                //     for($i=1;$i<=$request->imgs_counter;$i++) {
                //       $img= $request->file("banners".$i);
                //        $obj = new \App\Models\BannerImage();
                //       $response = image_save($img,config('global.banner_image_upload_dir'));
                //        if($response['status']){
                //           $obj->image =  $response['link'];
                //
                //        }
                //         $obj->banner_title = $request->{'title'.$i};
                //
                //        $obj->banner_id = $id;
                //        $obj->save();
                //     }
                // }
                }
            }
            echo json_encode(['status' => $status, 'message' => $message, 'errors' => $errors]);die();
        } else {
            $page_heading = "Create App Inner Banner";
            $banner_type = 1;
            $type= "";
            $banner= null;
            $images  = [];
            if(isset($request->id)) {
                $banner = BannerModel::find($request->id);
                $images = $banner->banner_image;
                $images = explode(", ",$images);
                $type= $banner->page_type;
            }
            return view('admin.banner.create', compact('page_heading','banner_type','banner','type','images'));
        }

    }



    public function delete($id = '')
    {
        BannerModel::where('id', $id)->delete();
        $status = "1";
        $message = "Banner removed successfully";
        echo json_encode(['status' => $status, 'message' => $message]);
    }
    public function delete_web_banner($id = '')
    {
        WebBannerModel::where('id', $id)->delete();
        $status = "1";
        $message = "Banner removed successfully";
        echo json_encode(['status' => $status, 'message' => $message]);
    }
    public function delete_image($id = '',$image = '')
    {
        $banner = \App\Models\BannerImage::where('banner_id',$id)->where('image',$image)->delete();
        $status = "1";
        $message = "Image deleted successfully";
        echo json_encode(['status' => $status, 'message' => $message]);
    }

}
