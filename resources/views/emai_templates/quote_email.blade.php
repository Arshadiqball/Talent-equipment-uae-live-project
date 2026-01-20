<table
  border="0"
  cellpadding="0"
  cellspacing="0"
  height="100%"
  width="100%"
  style="
    background: url('{{ asset('') }}admin-assets/assets/img/bg-1920x1080.jpg');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
  "
>
  <tbody>
    <tr>
      <td align="center" valign="top">
        <table
          border="0"
          cellpadding="0"
          cellspacing="0"
          width="600"
          style="
            background-color: #ffffff;
            border: 1px solid #dadada;
            border-radius: 3px !important;
          "
        >
          <tbody>
            <tr>
              <td style="background: #fff;border-bottom: 1px solid #eee;">
                <div
                  style="
                    padding: 15px 20px;
                    background: #f6f9ff;
                    padding-bottom: 15px;
                  "
                >
                  <table
                    style="
                      background: #f6f9ff;
                      font-family: Roboto, RobotoDraft, Helvetica, Arial,
                        sans-serif;
                      font-size: 14px;
                      width: 100%;
                    "
                  >
                    <tbody>
                      <tr>
                        <td>
                          <img
                            src="{{asset('web_assets')}}/assets/images/logo.png"
                            alt="logo"
                            style="height: 80px"
                          />
                          <h1
                            style="
                              color: #000000;
                              font-size: 30px;
                              line-height: 100%;
                            "
                          >
                            {{$subject??''}}
                          </h1>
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
                      <td
                        valign="top"
                        style="background-color: #ffffff; padding: 15px"
                      >
                        <table
                          border="0"
                          cellpadding="20"
                          cellspacing="0"
                          width="100%"
                          style="
                            font-family: Roboto, RobotoDraft, Helvetica, Arial,
                              sans-serif;
                          "
                        >
                          <tbody>
                            <tr>
                              <td valign="top" style="padding: 0px">
                                <div
                                  style="
                                    color: #636363;
                                    font-family: Roboto, RobotoDraft, Helvetica,
                                      Arial, sans-serif;
                                    font-size: 14px;
                                    line-height: 150%;
                                    text-align: left;
                                    margin-top: 30px;
                                  "
                                >
                                  <h4 style="font-weight: 600; font-size: 18px">
                                    Hi {{$name}},
                                  </h4>
                                  <p
                                    style="
                                      margin: 0 0 16px;
                                      font-size: 14px;
                                      line-height: 26px;
                                      color: #000000;
                                      text-align: left;
                                    "
                                  >
                                    {{$description ??''}}
                                  </p>
                                </div>
                              </td>
                            </tr>

                            <tr>
                              <table width="100%" class="table table-bordered" style="background: #f6f9ff;padding: 15px;
                              margin-top: 15px;">
                                <thead>
                                    <tr>
                                        <h4>BOOKING SUMMARY</h4>
                                    </tr>
                                  <tr>
                                    <?php $ordernumber = config('global.quote_prefix').date(date('Ymd', strtotime($datamain->created_at))).$datamain->id;
                                    ?>
                                    <td>
                                      @if($datamain->service_id == 5)Booking
                                      @else Quote @endif No.
                                    </td>
                                    <td>: {{$ordernumber}}</td>
                                    <td>Service</td>
                                    <td>: {{$datamain->service}}</td>
                                  </tr>
                                  <tr>
                                    <td>Customer</td>
                                    <td>
                                      : {{$datamain->name??$datamain->customer}}
                                    </td>
                                    <td>
                                      @if($datamain->service_id == 5)Booking
                                      @else Quote @endif Status
                                    </td>
                                    <td @if($datamain->
                                      status ==
                                      config('global.service_status_pending'))
                                      colspan="5" @endif>:
                                      {{service_status($datamain->status)}}
                                    </td>
                                  </tr>
                                  <tr>
                                    @if($datamain->status ==
                                    config('global.service_status_rejected'))
                                    <td>Reason</td>
                                    <td colspan="3">
                                      : {{$datamain->reject_reason}}
                                    </td>
                                    @endif
                                  </tr>
                                  <tr>
                                    @if($datamain->status >=
                                    config('global.service_quote_sent'))
                                    <td>Quote Price</td>
                                    <td>: {{$datamain->quote_price}}</td>
                                    @endif @if($datamain->status !=
                                    config('global.service_status_pending') &&
                                    $datamain->status !=
                                    config('global.service_status_rejected'))
                                    @if($datamain->quote_document)
                                    <td>Quote Doc</td>
                                    <td>
                                      :
                                      <a
                                        href="{{$datamain->quote_document}}"
                                        target="_blank"
                                        rel="noopener noreferrer"
                                        >View Document</a
                                      >
                                    </td>
                                    @endif @endif
                                  </tr>

                                  @if($datamain->service_id==1)
                                  <tr>
                                    <td>Doctor</td>
                                    <td>: {{$datamain->doctor->name}}</td>
                                    <td>Appointment Type</td>
                                    <td>
                                      : {{$datamain->appointment_types->name}}
                                    </td>
                                  </tr>
                                  <tr>
                                    <td>Date & Time</td>
                                    <td>
                                      : {{$datamain->date.' - '.date('h:i
                                      A',strtotime($datamain->time))}}
                                    </td>
                                  </tr>
                                  @endif @if($datamain->service_id==2)
                                  <tr>
                                    <td>Groomer</td>
                                    <td>: {{$datamain->groomer->name}}</td>
                                    <td>Date & Time</td>
                                  </tr>
                                  <tr>
                                    <td colspan="3">
                                      : {{$datamain->date.' - '.date('h:i
                                      A',strtotime($datamain->time))}}
                                    </td>
                                  </tr>
                                  <tr>
                                    <td>Grooming Type</td>
                                    <td colspan="3">
                                      : {{$datamain->grooming_type->name}}
                                    </td>
                                  </tr>
                                  @endif @if($datamain->service_id==3 ||
                                  $datamain->service_id==4)
                                  <tr>
                                    <td>Drop Off Date & Time</td>
                                    <td>
                                      : {{$datamain->drop_off_date.' -
                                      '.date('h:i
                                      A',strtotime($datamain->drop_off_time))}}
                                    </td>
                                    <td>Pick-up Date & Time</td>
                                    <td>
                                      : {{$datamain->pick_up_date.' -
                                      '.date('h:i
                                      A',strtotime($datamain->pick_up_time))}}
                                    </td>
                                  </tr>
                                  <tr>
                                    <td>Feeding Schedule</td>
                                    <td>
                                      : {{$datamain->feeding_schedules->name ??
                                      'N/A'}}
                                    </td>
                                    <td>Selected Foods</td>
                                    <td>
                                      @if($seleted_foods) {{$seleted_foods ? $seleted_foods : 'N/A'}}
                                      @else
                                      N/A
                                      @endif
                                    </td>
                                  </tr>

                                  <tr>
                                    <td>Preferred foods</td>
                                    <td>{{$datamain->food ? $datamain->food : 'N/A'}}</td>
                                    <td>Need Specific Medication</td>
                                    <td>
                                      : @if($datamain->specific_medication) Yes
                                      @else No @endif
                                    </td>
                                  </tr>

                                  <tr>
                                    <td>Additional Notes</td>
                                    <td colspan="5">: {{$datamain->notes ? $datamain->notes : 'N/A'}}</td>
                                  </tr>

                                  @endif @if($datamain->service_id==5)
                                  <tr>
                                    <td>Date</td>
                                    <td>: {{$datamain->date}}</td>

                                    <td>Seats</td>
                                    <td colspan="3">
                                      : {{$datamain->seats ?? ''}}
                                    </td>
                                  </tr>

                                  <tr>
                                    <td>Price</td>
                                    <td colspan="5">
                                      : AED {{$datamain->grand_total ?? ''}}
                                    </td>
                                  </tr>

                                  <tr>
                                    <td>Additional Notes</td>
                                    <td colspan="5">: {{$datamain->notes ? $datamain->notes : ''}}</td>
                                  </tr>

                                  @endif
                                </thead>
                              </table>
                              
                              @if($datamain->pets)
                           
                              <div class="table-responsive" style="background: #f6f9ff;padding: 15px;
                              margin-top: 15px;">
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
                                    <tr>
                                        <h4>PET DETAILS</h4>
                                    </tr>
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
                                        <p style="margin: 0 5px">
                                          Additonal Notes
                                        </p>
                                      </td>
                                      <td colspan="4">
                                        <p style="margin: 0 5px">
                                          : {{$pets->pets->additional_notes ? $pets->pets->additional_notes : 'N/A'}}
                                        </p>
                                      </td>
                                    </tr>
                                    @endforeach
                                  </thead>
                                </table>
                              </div>
                              @endif
                            </tr>
                            <tr>
                              <td style="padding: 15px">
                                <h4
                                  style="
                                    color: #000000;
                                    font-size: 14px;
                                    margin: 0px 0px 8px;
                                    text-align: left;
                                    font-weight: 700;
                                  "
                                >
                                  Much love,
                                </h4>
                                <p
                                  style="
                                    color: #000000;
                                    font-size: 16px;
                                    margin: 0px 0px 10px;
                                    text-align: left;
                                    font-weight: 700;
                                  "
                                >
                                  Talent Equipment Oil & Natural Gas LLC
                                </p>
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
                      <td valign="top" style="padding: 0">
                        <table
                          border="0"
                          cellpadding="10"
                          cellspacing="0"
                          width="100%"
                        >
                          <tbody>
                            <tr>
                              <td
                                colspan="2"
                                valign="middle"
                                style="
                                  padding: 0;
                                  border: 0;
                                  color: #aac482;
                                  font-family: Arial;
                                  font-size: 12px;
                                  line-height: 125%;
                                  text-align: center;
                                "
                              >
                                <p
                                  style="
                                    color: #ffffff;
                                    padding-top: 20px;
                                    margin-top: 0px;
                                  "
                                >
                                  © 2023 Talent Equipment Oil & Natural Gas LLC. All Rights Reserved.
                                </p>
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
