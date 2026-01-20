<table border="0" cellpadding="0" cellspacing="0" height="100%" width="100%" style="background: url('{{ asset('') }}admin-assets/assets/img/bg-1920x1080.jpg');
background-size: cover;
background-position: center;
background-repeat: no-repeat;">
    <tbody>
        <tr>
            <td align="center" valign="top">
                <table border="0" cellpadding="0" cellspacing="0" width="600"
                    style="background-color:#ffffff;border:1px solid #dadada;border-radius:3px!important">
                    <tbody>
                        <tr>
                            <td style="background: #fff;border-bottom: 1px solid #eee;">
                                <div style="padding:15px 20px;background:#f6f9ff;padding-bottom:15px">
                                    <table
                                        style="background:#f6f9ff;font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;width:100%">
                                        <tbody>
                                            <tr>
                                                <td>
                                                    <img src="{{asset('web_assets')}}/assets/images/logo.png"
                                                        alt="logo" style="height: 80px;">
                                                    <h1
                                                        style="color:#101942;font-size:30px;line-height:100%;margin: 0;">
                                                        Great news!</h1>
                                                </td>

                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td align="center" valign="top">
                                <table border="0" cellpadding="0" cellspacing="0" width="600">
                                    <tbody>
                                        <tr>
                                            <td valign="top" style="background-color:#ffffff;padding:px px 0">
                                                <table border="0" cellpadding="20" cellspacing="0" width="100%"
                                                    style="font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif">
                                                    <tbody>
                                                        <tr>
                                                            <td valign="top" style="padding-bottom:0px">

                                                                <div
                                                                    style="color:#636363;font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;line-height:150%;text-align:left;margin-top:30px">
                                                                    <h4 style="font-weight:600;font-size:18px">Hi
                                                                        {{$name}},</h4>
                                                                    <p
                                                                        style="margin:0 0 16px;font-size:14px;line-height:26px;color:#000000;text-align:left">
                                                                        Your Booking Request<b>
                                                                            #{{config('global.order_prefix').date(date('Ymd',
                                                                            strtotime($order->created_at))).$order->order_id}}</b>
                                                                        has been received on
                                                                        {{date('d F Y h:i A',strtotime($order->booking_date))}}
                                                                        We will contact you shortly and proceed with the
                                                                        Booking.</p>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <p style="font-weight:600;color:#5dbf13;font-size:18px">
                                                                    {{$order->status_text}}!</p>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <table style="width: 100%;">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td
                                                                                style="width:100%;background:#f6f9ff;padding:15px 10px;font-size:14px">
                                                                                <h4>BOOKING SUMMARY</h4>
                                                                                <table
                                                                                    style="font-size:14px;width:100%">
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td>
                                                                                                <table
                                                                                                    style="font-size:14px;width:100%">
                                                                                                    <tbody>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Quote
                                                                                                                No:</td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                #{{$order->ord_no}}
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Service:
                                                                                                            </td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Veterinary
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Pet:
                                                                                                            </td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Jumbo
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Appointment
                                                                                                                type:
                                                                                                            </td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Grooming
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Drop Off
                                                                                                                Date:
                                                                                                            </td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                2023-08-16
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                Drop Off
                                                                                                                Time:
                                                                                                            </td>
                                                                                                            <td
                                                                                                                style="padding:5px">
                                                                                                                08:30 AM
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <td
                                                                                                            style="padding:5px">
                                                                                                            Doctor:</td>
                                                                                                        <td
                                                                                                            style="padding:5px">
                                                                                                            Dr.Fathima
                                                                                                        </td>
                                                                                        </tr>



                                                                                    </tbody>
                                                                                </table>
                                                                            </td>

                                                                        </tr>
                                                                        <tr>
                                                                            <td
                                                                                style="width:100%;background:#f6f9ff;padding:15px 0;font-size:14px">
                                                                                <h4>BOOKING ADDRESS</h4>
                                                                                <p
                                                                                    style="font-weight:700;margin-bottom:0px">
                                                                                    {{$order->address->address_type}}
                                                                                </p>
                                                                                <p
                                                                                    style="margin-top:5px;line-height:22px">
                                                                                    {{$order->address->location}} <br>
                                                                                </p>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td>
                                                                              
                                                                                <h4>PET DETAILS</h4>
                                                                                
                                                                                <div class="table-responsive" style="background: #f6f9ff;">
                                                                                  <table
                                                                                    width="100%"
                                                                                    class="table table-bordered"
                                                                                    style="
                                                                                      width: 100%;
                                                                                      
                                                                                      padding: 15px 0;
                                                                                      font-size: 14px;
                                                                                    "
                                                                                  >
                                                                                    <thead>
                                                                                      
                                                                                      @foreach($datamain->pets as $pets)
                                                                                      <tr>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">Name</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->name}}
                                                                                          </p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">Species</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->sps->name}}
                                                                                          </p>
                                                                                        </td>
                                                                                      </tr>
                                                                                      <tr>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">Breed</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : @if(isset($pets->pets->breed->name))
                                                                                            {{$pets->pets->breed->name}} @endif
                                                                                          </p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">Sex</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : @if($pets->pets->sex==1) Male @else
                                                                                            Female @endif
                                                                                          </p>
                                                                                        </td>
                                                                                      </tr>
                                                                                      <tr>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">DOB</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->dob}}
                                                                                          </p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            Weight (lbs)
                                                                                          </p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->weight}}
                                                                                          </p>
                                                                                        </td>
                                                                                      </tr>
                                                  
                                                                                      <tr>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">Food</p>
                                                                                        </td>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->food}}
                                                                                          </p>
                                                                                        </td>
                                                                                      </tr>
                                                                                      <tr>
                                                                                        <td>
                                                                                          <p style="margin: 0 5px">
                                                                                            Additonal Notes
                                                                                          </p>
                                                                                        </td>
                                                                                        <td colspan="4">
                                                                                          <p style="margin: 0 5px">
                                                                                            : {{$pets->pets->additional_notes}}
                                                                                          </p>
                                                                                        </td>
                                                                                      </tr>
                                                                                      @endforeach
                                                                                    </thead>
                                                                                  </table>
                                                                                </div>
                                                                               
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </td>
                                        </tr>


                                       
                                        <tr>
                                            <td>
                                                <h4
                                                    style="color:#000000;font-size:14px;margin:0px 0px 8px;text-align:left;font-weight:700">
                                                    Much love,</h4>
                                                <p
                                                    style="color:#000000;font-size:16px;margin:0px 0px 10px;text-align:left;font-weight:700">
                                                    Talent Equipment Oil & Natural Gas LLC</p>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>

    </tbody>
</table>
</td>
</tr>
<tr>
    <td align="center" valign="top">

        <table border="0" cellpadding="10" cellspacing="0" width="600">
            <tbody>
                <tr>
                    <td align="center" valign="top">
                        <table border="0" cellpadding="10" cellspacing="0" width="600">
                            <tbody>
                                <tr>
                                    <td valign="top" style="padding:0">
                                        <table border="0" cellpadding="10" cellspacing="0" width="100%">
                                            <tbody>
                                                <tr>
                                                    <td colspan="2" valign="middle"
                                                        style="padding:0;border:0;color:#aac482;font-family:Arial;font-size:12px;line-height:125%;text-align:center">
                                                        <p style="color:#ffffff;padding-top:20px;margin-top:0px">
                                                            © 2023 Talent Equipment Oil & Natural Gas LLC. All Rights Reserved.</p>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </tbody>
        </table>

    </td>
</tr>
</tbody>
</table>