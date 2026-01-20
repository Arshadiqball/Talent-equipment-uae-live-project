<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Models\AppointmentTypes;
use App\Models\Breeds;
use App\Models\ContactUs;
use App\Models\DoctorCalender;
use App\Models\Doctors;
use App\Models\FeedingSchedules;
use App\Models\Foods;
use App\Models\GroomerCalender;
use App\Models\Groomers;
use App\Models\GroomingTypes;
use App\Models\MyPets;
use App\Models\RoomTypes;
use App\Models\Species;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Validator;
use App\Models\ServiceQuotes;
use App\Models\VendorModel;
use App\Models\VendorServiceTimings;
use App\Models\DoggyPlayTimeDates;
use DateTime;
class DoggyPlayTimeDatesController extends Controller
{
    public function get_doggy_play_time_dates_list(Request $request){
            
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];

        $now = time_to_uae(now(),'Y-m-d H:i:s');
        $dates = DoggyPlayTimeDates::where('date', '>=',$now)->orderBy('date', 'ASC')
        // ->where('vendor_id', $ID)
        ->get();
        $Months = [];
        $Dates = [];
        $dates_only = [];
        $vendorIds = \App\Models\VendorModel::where(['role'=>'3','deleted'=>'0'])->orderBy('id','desc')->pluck('id')->toArray();
        $holiday_dates = \App\Models\VendorHolidayDates::where([['date','>=',time_to_uae(now(),'Y-m-d')]])->whereIn('vendor_id',$vendorIds)->pluck('date')->toArray();

        foreach ($dates as $key => $Date) {
            $DateTime = new DateTime($Date->date);

            if(in_array($DateTime->format('Y-m-d'), $holiday_dates)){
                continue;
            }
            if(in_array($DateTime->format('Y-m-d'), $dates_only)){
            }
            
            $filled = 0;
            if($key == 0){
                $filled      = 0;
            }

            $filled = ServiceQuotes::where('date', '>=',time_to_uae(now(),'Y-m-d H:i:s'))
                // ->select('seats')
                ->where('service_id', 5)
                ->whereIn('status',[0,1,3,5,6])
                ->whereDate('date',  $Date->date)
                ->sum('seats');
            $available_slots = (($Date->total_seats ?? 0) - $filled);
            if(!($available_slots > 0)){
                continue;
            }
            array_push($dates_only, $DateTime->format('Y-m-d'));
            array_push($Dates, [
                    'dates'             => $DateTime->format('Y-m-d'),
                    'days'              => $DateTime->format('M d'),
                    'month'             => $DateTime->format('F-Y'),
                    // 'total_seats'         => $Date->total_seats,
                    // 'filled_slots'      => $filled ?? 0,
                    // 'available_slots'   => $Date->total_seats - ($filled ?? 0),
                 ]);
            if(!in_array($DateTime->format('F-Y'), $Months)){
                array_push($Months, $DateTime->format('F-Y'));
            }
        }


        // change date version
        // $filled = abs($filled);
        // $db_date = DoggyPlayTimeDates::whereDate('date',  date('Y-m-d', strtotime($Dates[0]['dates'])))
        // // ->where('vendor_id', $ID)
        // ->first();

        // $available_slots = (($db_date->total_seats) - $filled);
        $o_data = [
            'dates' => $Dates,
            'months' => $Months,
            'dates_only' => $dates_only,
            'dates_string' => json_encode($dates_only),
            // 'total_seats' => $db_date->total_seats,
            // 'filled_slots' => ($filled ?? 0),
            // 'available_slots' => ($available_slots < 0 ? 0 : $available_slots),
        ];
        if(!$request->is_web){
            unset($o_data['dates_only']);
            unset($o_data['dates_string']);
        }
        $o_data = convert_all_elements_to_string($o_data);
        return  response()->json(['status' => $status, 'error' => (object) $errors, 'message' => $message, 'oData' =>  (object) $o_data], 200);

    }
    public function get_doggy_play_time_date(Request $request, $date){
            
        $status = "1";
        $message = "";
        $o_data = [];
        $errors = [];

        $db_date = DoggyPlayTimeDates::whereDate('date',  date('Y-m-d', strtotime($date)))
        // ->where('vendor_id', $ID)
        ->where('date', '>=',time_to_uae(now(),'Y-m-d H:i:s'))
        ->first();
        
        $total_seats = $db_date->total_seats??0;
        if($request->pet_id)
        {
          $petdata = MyPets::find($request->pet_id);
          if($petdata)
          {
            $size    = $petdata->size;
          if($size == 2)
          {
             $total_seats = $db_date->total_seats_medium;
          }
          if($size == 3)
          {
             $total_seats = $db_date->total_seats_big;
          }
          }
          
        }
        

        $vendorIds = \App\Models\VendorModel::where(['role'=>'3','deleted'=>'0'])->orderBy('id','desc')->pluck('id')->toArray();
        $holiday_dates = \App\Models\VendorHolidayDates::where([['date','>=',time_to_uae(now(),'Y-m-d')]])->whereIn('vendor_id',$vendorIds)->pluck('date')->toArray();

        $DateTime = new DateTime($db_date->date);
        $available_slots = 0;
        if(!in_array($DateTime->format('Y-m-d'), $holiday_dates)){
           $filled = ServiceQuotes::where('date', '>=',time_to_uae(now(),'Y-m-d H:i:s'))
                // ->select('seats')
                ->where('service_id', 5)
                ->whereIn('status',[0,1,3,5,6]);
           if(!empty($size))
           {
            $filled = $filled->where('pet_size', $size);
           }
           $filled = $filled->whereDate('date',  $date)
                ->sum('seats');
            $available_slots = ($total_seats - $filled);

            $filled = abs($filled);
        }else{
            $db_date = new DoggyPlayTimeDates();
        }
        $slottimimg = [];
        /*if(isset($db_date) && ($db_date->slote=="1" ||  $db_date->slote=="3" ) ) {
            $slottimimg[] = ["id"=>"1","time"=>"9:00 am - 1:00 pm"];
        } 
        if(isset($db_date) && ($db_date->slote=="2" ||  $db_date->slote=="3" ) ) {
            $slottimimg[] =  ["id"=>"2","time"=>"1:00 pm - 5:00 pm"];
        }
        if(isset($db_date) && ($db_date->slote=="3" ) ) {
            $slottimimg[] = ["id"=>"3","time"=>"Whole day"];
        }*/
        $slottimimg  = array_values(config('global.slote_timing'));
        $o_data = [
            'price'       => $db_date->price ?? 0,
            'total_seats'       => $total_seats ?? 0,
            'filled_slots'      => $filled ?? 0,
            'available_slots'   => ($available_slots < 0 ? 0 : $available_slots),
            'date_data'         => $db_date,
            'slottimimg'        =>$slottimimg
        ];
        $o_data = convert_all_elements_to_string($o_data);
        return  response()->json(['status' => $status, 'error' => (object) $errors, 'message' => $message, 'oData' =>  (object) $o_data], 200);

    }

    

}
