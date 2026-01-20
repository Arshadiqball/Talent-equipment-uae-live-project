<table border="0" cellpadding="0" cellspacing="0" height="100%" width="100%">
    <tbody>
        <tr>
            <td align="center" valign="top">
                <table border="0" cellpadding="0" cellspacing="0" width="600" style="background-color:#ffffff;border:1px solid #dadada;border-radius:3px!important">
                    <tbody>
                        <tr>
                            <td>
                                <div style="padding:15px 20px;background:#f6f9ff;padding-bottom:15px">
                                    <table style="background:#f6f9ff;font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;width:100%">
                                        <tbody>
                                            <tr>
                                                <td>
                                                    <h1 style="color:#000000;font-size:30px;line-height:100%">{{$subject??''}}</h1>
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
                                        <table border="0" cellpadding="20" cellspacing="0" width="100%" style="font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif">
                                            <tbody>
                                            <tr>
                                                <td valign="top" style="padding-bottom:0px">
  
                                                    <div style="color:#636363;font-family:Roboto,RobotoDraft,Helvetica,Arial,sans-serif;font-size:14px;line-height:150%;text-align:left;margin-top:30px">
                                                        <h4 style="font-weight:600;font-size:18px">Hi {{$name}},</h4>
                                                        <p style="margin:0 0 16px;font-size:14px;line-height:26px;color:#000000;text-align:left">
                                                          {{$description ??''}}
                                                        </p>
                                                    </div>
                                                </td>
                                        
                                            </tr>
                                          
                                           
                                            <tr>
                                                <table width="100%" class="table table-bordered">
                                                    <thead>
                                                        <tr>
                                                             <?php $ordernumber = config('global.quote_prefix').date(date('Ymd', strtotime($datamain->created_at))).$datamain->id; ?>
                                                            <th> @if($datamain->service_id == 5)Booking @else Quote @endif No.</th>
                                                            <th>: {{$ordernumber}}</th>
                                                            <th>Service</th>
                                                            <th>: {{$datamain->service}}</th>
                                                            <th>Customer</th>
                                                            <th>: {{$datamain->name??$datamain->customer}}</th>
                                                        </tr>
                                                        <tr>
                                                            <th> @if($datamain->service_id == 5)Booking @else Quote @endif Status  </th>
                                                            <th @if($datamain->status == config('global.service_status_pending')) colspan="5" @endif>: {{service_status($datamain->status)}}</th>
                                                            @if($datamain->status == config('global.service_status_rejected'))
                                                                <th >Reason  </th>
                                                                <th colspan="3">: {{$datamain->reject_reason}}</th>
                                                            @endif
                                                            @if($datamain->status >= config('global.service_quote_sent'))
                                                                <th >Quote Price  </th>
                                                                <th >: {{$datamain->quote_price}}</th>
                                                            @endif
                                                            @if($datamain->status != config('global.service_status_pending') && $datamain->status != config('global.service_status_rejected'))
                                                                @if($datamain->quote_document)
                                                                <th >Quote Doc  </th>
                                                                <th >: 
                                                                        <a href="{{$datamain->quote_document}}" target="_blank" rel="noopener noreferrer">View Document</a>
                                                                </th>
                                                                @endif
                                                            @endif
                                                        </tr>

                                                        @if($datamain->service_id==1)
                                                        <tr>
                                                            <th>Doctor</th>
                                                            <th>: {{$datamain->doctor->name}}</th>
                                                            <th>Appointment Type</th>
                                                            <th>: {{$datamain->appointment_types->name}}</th>
                                                            <th>Date & Time</th>
                                                            <th>: {{$datamain->date.' - '.date('h:i A',strtotime($datamain->time))}}</th>
                                                        </tr>
                                                        @endif

                                                        @if($datamain->service_id==2)
                                                        <tr>
                                                            <th>Groomer</th>
                                                            <th>: {{$datamain->groomer->name}}</th>
                                                            <th>Date & Time</th>
                                                            <th colspan="3">: {{$datamain->date.' - '.date('h:i A',strtotime($datamain->time))}}</th>
                                                        </tr>
                                                        <tr>
                                                            <th>Grooming Type</th>
                                                            <th colspan="5">: {{$datamain->grooming_type->name}}</th>
                                                        </tr>
                                                        @endif


                                                        @if($datamain->service_id==3 || $datamain->service_id==4)
                                                        <tr>
                                                            <th>Drop Off Date & Time  </th>
                                                            <th>: {{$datamain->drop_off_date.' - '.date('h:i A',strtotime($datamain->drop_off_time))}}</th>
                                                            <th>Pick-up Date & Time  </th>
                                                            <th>: {{$datamain->pick_up_date.' - '.date('h:i A',strtotime($datamain->pick_up_time))}}</th>
                                                            <th>Feeding Schedule</th>
                                                            <th>: {{$datamain->feeding_schedules->name ?? ''}}</th>
                                                        </tr>

                                                        <tr>
                                                            <th>Selected Foods  </th>
                                                            <th> 
                                                                @if($seleted_foods)
                                                                {{$seleted_foods}}
                                                                @endif
                                                            </th>
                                                            <th>Entered Foods  </th>
                                                            <th>{{$datamain->food}}</th>
                                                            <th >Need Specific Medication  </th>
                                                            <th>: @if($datamain->specific_medication) Yes @else No @endif</th>
                                                        </tr>

                                                        <tr>
                                                            <th>Additional Notes  </th>
                                                            <th colspan="5">: {{$datamain->notes}}</th>
                                                            
                                                        </tr>


                                                        @endif

                                                        @if($datamain->service_id==5)
                                                        <tr>
                                                            <th>Date  </th>
                                                            <th>: {{$datamain->date}}</th>
                                                            
                                                            <th>Seats</th>
                                                            <th colspan="3">: {{$datamain->seats  ?? ''}}</th>
                                                        </tr>

                                                        <tr>
                                                            <th>Price  </th>
                                                            <th colspan="5">: AED {{$datamain->grand_total ?? ''}}</th>
                                                        </tr>

                                                        <tr>
                                                            <th>Additional Notes  </th>
                                                            <th colspan="5">: {{$datamain->notes}}</th>
                                                            
                                                        </tr>


                                                        @endif
                                                        
                                                       
                                                    </thead>

                                                </table>
                                                <br>
                                                @if($datamain->pets)
                                                <h5>Pet Details </h5>
                                                <div class="table-responsive">
                                                    <table width="100%" class="table table-bordered">
                                                        <thead>
                                                            @foreach($datamain->pets as $pets)
                                                            <tr>
                                                                <th>Name</th>
                                                                <th>: {{$pets->pets->name}}</th>
                                                                <th>Species</th>
                                                                <th>: {{$pets->pets->sps->name}}</th>
                                                                <th>Breed</th>
                                                                <th>: 
                                                                    @if(isset($pets->pets->breed->name))
                                                                    {{$pets->pets->breed->name}}
                                                                    @endif
                                                                </th>
                                                            </tr>

                                                            <tr>
                                                                <th>Sex</th>
                                                                <th>: @if($pets->pets->sex==1) Male @else Female @endif </th>
                                                                <th>DOB</th>
                                                                <th>: {{$pets->pets->dob}}</th>
                                                                <th>Weight (lbs)</th>
                                                                <th>: {{$pets->pets->weight}}</th>
                                                            </tr>

                                                            <tr>
                                                                <th>Food</th>
                                                                <th>: {{$pets->pets->food}} </th>
                                                                <th>Additonal Notes</th>
                                                                <th colspan="3">: {{$pets->pets->additional_notes}}</th>
                                                                
                                                            </tr>
                                                            @endforeach
                                                        </thead>

                                                    </table>
                                                </div>
                                                @endif
                                            </tr>
                                            <tr>
                                                <td>
                                                    <h4 style="color:#000000;font-size:14px;margin:0px 0px 8px;text-align:left;font-weight:700">Much love,</h4>
                                                    <p style="color:#000000;font-size:16px;margin:0px 0px 10px;text-align:left;font-weight:700">HOP</p>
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
                                        <td colspan="2" valign="middle" style="padding:0;border:0;color:#aac482;font-family:Arial;font-size:12px;line-height:125%;text-align:center">
                                            <p style="color:#ffffff;padding-top:20px;margin-top:0px">
                                                © 2023 HOP. All Rights Reserved.</p>
                                        </td>
                                    </tr>
                                    </tbody>
                                </table>
                        </td></tr>
                        </tbody>
                    </table>
                </td>
                </tr>
            </tbody>
        </table>
  
        </td></tr>
    </tbody>
  </table>