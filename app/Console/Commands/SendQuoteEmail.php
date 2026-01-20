<?php

namespace App\Console\Commands;
use Illuminate\Console\Command;
use App\Models\OrderModel;
use App\Models\OrderProductsModel;
use DB;

class SendQuoteEmail extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'send:send_quote_email {--uri=} {--uri2=} {--uri3=} {--uri4=} {--uri5=}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Send Booking Email';

    /**
     * Create a new command instance.
     *
     * @return void
     */
    public function __construct()
    {
        parent::__construct();
    }

    /**
     * Execute the console command.
     *
     * @return int
     */
    public function handle()
    {
        $subject = "Booking Placed Successfully";
        $to =  urldecode($this->option("uri"));
        $record_id = $this->option("uri2");
        $name = urldecode($this->option("uri3"));
        $user_id = $this->option("uri4");
        $description = urldecode($this->option("uri5"));

        $datamain = \App\Models\ServiceQuotes::select('service_quotes.*','users.name as customer','services.name as service')->join('users', 'users.id', '=', 'service_quotes.user_id')->join('services', 'services.id', '=', 'service_quotes.service_id')->where(['service_quotes.deleted' => 0,'service_quotes.id'=>$record_id])->with(['pets','appointment_types','feeding_schedules','doctor','groomer','play_staff','grooming_type','s_food'])
        
        ->first();
        $page_heading = $datamain->service_id == 5 ? 'Service Booking' :"Service Quote";
        // $seleted_foods = \App\Models\ServiceFoods:: select('name')->join('foods','foods.id','service_foods.food_id')->where('service_id',$datamain->service_id)->get()->toArray();
        // $seleted_foods = implode(", ",array_column($seleted_foods,'name'));
        $seleted_foods = \App\Models\ServiceFoods::select('name')->join('foods','foods.id','service_foods.food_id')->where('service_id',$record_id)->get()->toArray();


        //$seleted_foods = implode(", ",array_column($seleted_foods,'name'));
        $seleted_foods = $datamain->food ? $datamain->food :   implode(", ",array_column($seleted_foods,'name'));
        //$seleted_foods = $datamain->s_food->name  ?? '';

        $order = null;
        $mailbody = view('emai_templates.quote_email', compact('order', 'name','subject','description','datamain','seleted_foods'));

        
        send_email($to, $subject, $mailbody);
    }
}
