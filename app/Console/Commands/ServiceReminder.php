<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Kreait\Firebase\Contract\Database;
use App\Models\ServiceQuotes;
use App\Models\User;

class ServiceReminder extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'service_request:reminder';
    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Create a new command instance.
     *
     * @return void
     */
    public function __construct(Database $database)
     {
         parent::__construct();
         $this->database = $database;
     }

    /**
     * Execute the console command.
     *
     * @return int
     */
    public function handle()
    {
        $daycheck = date('Y-m-d',strtotime("+1 day"));
        $orders = ServiceQuotes::with(['user'])->where('date', $daycheck)->whereIn('service_id',[2])->where('reminder_sent',0)->where('quote_price','>',0)->get();
        print_r($daycheck);
        foreach ($orders  as $key => $order) {
           $title           = 'Service Reminder';
            $description    = "New service scheduled for ".date('d-M-Y',strtotime($order->date));
            $ntype          = 'service_reminder';
            if($order->service_id == 2) {
                $ntype          = 'grooming_service_reminder';
                $description    = "Your grooming service scheduled for ".date('d-M-Y',strtotime($order->date))." at ".date('h:i A',strtotime($order->time));

            } else if($order->service_id == 3) {
                $ntype          = 'boarding_service_reminder';
                $description    = "Your boarding service scheduled for ".date('d-M-Y',strtotime($order->date))." at ".date('h:i A',strtotime($order->time));

            } else if($order->service_id == 4) {
                $ntype          = 'daycare_service_reminder';
                $description    = "Your day care service scheduled for ".date('d-M-Y',strtotime($order->date))." at ".date('h:i A',strtotime($order->time));

            } 
            if($ntype != ''){
                $customer = $order->user;
                $notification_id = time();
                if (!empty($customer->firebase_user_key)) {
                    $obj = ServiceQuotes::find($order->id);
                   // $obj->reminder_sent = "1";
                    $obj->save();
                    $notification_data["Nottifications/" . $customer->firebase_user_key . "/" . $notification_id] = [
                        "title" => $title,
                        "description" => $description,
                        "notificationType" => $ntype,
                        "createdAt" => gmdate("d-m-Y H:i:s", $notification_id),
                        "orderId" => (string) $order->id,
                        "invoiceId" => (string) $order->id,
                        "serviceId" => (string) $order->id,
                        "service_Id" => (string) $order->service_id,
                        "url" => "",
                        "imageURL" => '',
                        "read" => "0",
                        "seen" => "0",
                    ];
                    $this->database->getReference()->update($notification_data);
                }

                if (!empty($customer->user_device_token)) {
                    send_single_notification($customer->user_device_token, [
                        "title" => $title,
                        "body" => $description,
                        "icon" => 'myicon',
                        "sound" => 'default',
                        "click_action" => "EcomNotification"],
                        ["type" => $ntype,
                            "notificationID" => $notification_id,
                            "orderId" => (string) $order->id,
                            "invoiceId" => (string) $order->id,
                            "serviceId" => (string) $order->id,
                        "service_Id" => (string) $order->service_id,
                            "imageURL" => "",
                        ]);
                }
            }
        }

        $orders = ServiceQuotes::with(['user'])->where('drop_off_date', $daycheck)->whereIn('service_id',[3,4])->where('reminder_sent',0)->where('status','>=',5)->get();
        print_r($daycheck);
        foreach ($orders  as $key => $order) {
           $title           = 'Service Reminder';
            $description    = "New service scheduled for ".date('d-M-Y',strtotime($order->date));
            $ntype          = 'service_reminder';
             if($order->service_id == 3) {
                $ntype          = 'boarding_service_reminder';
                $description    = "Your boarding service scheduled for ".date('d-M-Y',strtotime($order->drop_off_date))." at ".date('h:i A',strtotime($order->drop_off_time));

            } else if($order->service_id == 4) {
                $ntype          = 'daycare_service_reminder';
                $description    = "Your day care service scheduled for ".date('d-M-Y',strtotime($order->drop_off_date))." at ".date('h:i A',strtotime($order->drop_off_time));

            } 
            if($ntype != ''){
                $customer = $order->user;
                $notification_id = time();
                if (!empty($customer->firebase_user_key)) {
                    $obj = ServiceQuotes::find($order->id);
                    //$obj->reminder_sent = "1";
                    $obj->save();
                    $notification_data["Nottifications/" . $customer->firebase_user_key . "/" . $notification_id] = [
                        "title" => $title,
                        "description" => $description,
                        "notificationType" => $ntype,
                        "createdAt" => gmdate("d-m-Y H:i:s", $notification_id),
                        "orderId" => (string) $order->id,
                        "invoiceId" => (string) $order->id,
                        "serviceId" => (string) $order->id,
                        "service_Id" => (string) $order->service_id,
                        "url" => "",
                        "imageURL" => '',
                        "read" => "0",
                        "seen" => "0",
                    ];
                    $this->database->getReference()->update($notification_data);
                }

                if (!empty($customer->user_device_token)) {
                    send_single_notification($customer->user_device_token, [
                        "title" => $title,
                        "body" => $description,
                        "icon" => 'myicon',
                        "sound" => 'default',
                        "click_action" => "EcomNotification"],
                        ["type" => $ntype,
                            "notificationID" => $notification_id,
                            "orderId" => (string) $order->id,
                            "invoiceId" => (string) $order->id,
                            "serviceId" => (string) $order->id,
                            "service_Id" => (string) $order->service_id,
                            "imageURL" => "",
                        ]);
                }
            }
        }
    }
}