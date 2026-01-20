<h2 class="d-flex justify-content-between align-items-center gap-2">My Bookings 

@if($booking->status == '0') 
<!-- //pending -->
<span class="badge bg-dark fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif
@if($booking->status == '1') 
<!-- //quote sent -->
<span class="badge bg-dark fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif
@if($booking->status == '2') 
<!-- //quote accepted -->
<span class="badge bg-danger fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif
@if($booking->status == '3') 
<!-- //reject -->
<span class="badge bg-success fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif

@if($booking->status == '5') 
<!-- //paid -->
<span class="badge bg-success fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif
@if($booking->status == '6') 
<!-- //confirmed by admin -->
<span class="badge bg-success fw-bold h5 text-white mb-0">{{$booking->status_text}}</span>
@endif

</h2>
@if($booking->status >= '1')
    <h5 class="w-100 text-end">  @if($booking->service_id == 5) Booking @else Quote @endif  price: <span class="badge bg-dark fw-bold">{{config('global.default_currency_code')}} {{$booking->price ? $booking->price :  $booking->grand_total}}</span></h5>
@endif
<!-- Start Wishlist Area -->
<div class="checkout-area veterinary-area">
    <!-- <div class="user-actions">
        <span>Returning customer? <a href="profile-authentication.html">Click here to login</a></span>
    </div> -->
    
    <div class="row">
        <div class="col-lg-12 col-md-12">
            <div class="billing-details">
                <div class="row">
                    
                    
                    <div class="col-xl-4 col-lg-6 col-md-12">
                        <div class="form-group custom-select-design">
                            <label>@if($booking->service_id == 5)Booking @else Quote @endif No</label>
                            <select name="cars" class="custom-select" disabled  >
                                <option value="" selected>{{$booking->booking_number}}</option>
                                
                              </select>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6 col-md-12">
                        <div class="form-group custom-select-design">
                            <label>Service</label>
                            <select name="cars" class="custom-select" disabled data-placeholder="Select your Pet" multiple>
                                <option value="" selected>{{$booking->service}}</option>
                                
                              </select>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6 col-md-12">
                        <div class="form-group custom-select-design">
                            <label>Pet</label>
                            <select name="cars" class="custom-select" disabled data-placeholder="Select your Pet" multiple>
                                <option value="" selected>{{$booking->pets}}</option>
                                
                              </select>
                        </div>
                    </div>
                    @if($booking->appointment_type_text)
                    <div class="col-xl-4 col-lg-6 col-md-12">
                        <div class="form-group">
                            <label>Appointment type</label>
                            <!-- <input type="text" class="form-control"> -->
                            <select name="cars" class="form-select mb-0" disabled>
                                <option  selected>{{$booking->appointment_type_text}}</option>
                              </select>
                        </div>
                    </div>
                    @endif
                    @if($booking->grooming_service_name)
                    <div class="col-xl-4 col-lg-6 col-md-12">
                        <div class="form-group">
                            <label>Service type</label>
                            <!-- <input type="text" class="form-control"> -->
                            <select name="cars" class="form-select mb-0" disabled>
                                <option  selected>{{$booking->grooming_service_name}}</option>
                              </select>
                        </div>
                    </div>
                    @endif
                    @if($booking->service_id == 1 || $booking->service_id == 2)
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='date w-100' >
                                    <label for="datepicker" >Date</label> 
                                        <input type="text" disabled iautocomplete="off" class="form-control" value="{{$booking->date}}" placeholder="Date">
                                       
                                </div>
                             </div>
                        </div>
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class=' time w-100' >
                                    <label for="datepicker" >Time</label>
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->time ? date('h:i A',strtotime($booking->time)) : ''}}" class="form-control " placeholder="Time">
                                        
                                </div>
                             </div>
                        </div>
                        @if($booking->doctor)
                            <div class="col-xl-4 col-lg-6 col-md-12">
                                <div class="form-group">
                                    <label>Doctor</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="cars" class="form-select mb-0" disabled>
                                        <option value="" selected>{{$booking->doctor->name}}</option>
                                      </select>
                                </div>
                            </div>
                        @endif
                        @if($booking->groomer_name)
                            <div class="col-xl-4 col-lg-6 col-md-12">
                                <div class="form-group">
                                    <label>Groomer</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="cars" class="form-select mb-0" disabled>
                                        <option value="" selected>{{$booking->groomer_name}}</option>
                                      </select>
                                </div>
                            </div>
                        @endif
                    @endif

                    @if($booking->service_id == 5)
                    <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='date' >
                                    <label for="datepicker">Date</label> 
                                        <input type="text" disabled iautocomplete="off" class="form-control" value="{{$booking->date}}" placeholder="Date">
                                       
                                </div>
                             </div>
                        </div>
                    @endif
                    @if($booking->seats )
                    <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class=' ' >
                                    <label for="datepicker">Seats</label>  
                                        <input type="text" disabled iautocomplete="off" class="form-control" value="{{$booking->seats}}" placeholder="Date">
                                      
                                </div>
                             </div>
                        </div>
                    @endif
                    @if($booking->service_id == 4 || $booking->service_id == 3)
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='date' >
                                    <label for="datepicker">Drop Off Date</label>    
                                        <input type="text" disabled iautocomplete="off" class="form-control" value="{{$booking->drop_off_date}}" placeholder="Date">
                                    
                                </div>
                             </div>
                        </div>
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class=' time w-100' >
                                    <label for="datepicker w-100">Drop Off Time</label> 
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->drop_off_time ? date('h:i A',strtotime($booking->drop_off_time)) : ''}}" class="form-control " placeholder="Time">
                                       
                                </div>
                             </div>
                        </div>
                        @if($booking->service_id == 3)
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='date' >
                                    <label for="datepicker">Pick up Date</label>  
                                        <input type="text" disabled iautocomplete="off" class="form-control" value="{{$booking->pick_up_date}}" placeholder="Date">
                                      
                                </div>
                             </div>
                        </div>
                        @endif
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class=' time w-100' >
                                    <label for="datepicker w-100">Pick-up Time</label>    
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->pick_up_time ? date('h:i A',strtotime($booking->pick_up_time)) : ''}}" class="form-control " placeholder="">
                                    
                                </div>
                             </div>
                        </div>

                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='  w-100' >
                                    <label for=" w-100" class="w-100">Food</label> 
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->seleted_foods ? $booking->seleted_foods : 'N/A'}}" class="form-control " placeholder="">
                                       
                                </div>
                             </div>
                        </div>

                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='  w-100' >
                                    <label for=" w-100" class="w-100">Medicine Instructions </label>  
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->medicine_instructions ? $booking->medicine_instructions : 'N/A'}}" class="form-control " placeholder="">
                                      
                                </div>
                             </div>
                        </div>
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='  w-100' >
                                    <label for=" w-100" class="w-100">Feeding Schedule</label>    
                                    <input type="text" disabled id="" autocomplete="off" value="{{$booking->feeding_schedule_text ? $booking->feeding_schedule_text : 'N/A'}}" class="form-control " placeholder="">
                                    
                                </div>
                             </div>
                        </div>
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <div class='  w-100' >
                                    <label for=" w-100" class="w-100">Additional Notes </label>  
                                        <input type="text" disabled id="" autocomplete="off" value="{{$booking->additional_notes ? $booking->additional_notes : 'N/A'}}" class="form-control " placeholder="">
                                     
                                </div>
                             </div>
                        </div>
                        
                        <div class="col-xl-4 col-lg-6 col-md-12">
                            <div class="form-group">
                                <label>Room</label>
                                <!-- <input type="text" class="form-control"> -->
                                <select name="cars" class="form-select" disabled>
                                    <option value="" selected>{{$booking->room ? $booking->room :'N/A' }}</option>
                                  </select>
                            </div>
                        </div>
                    @endif


                    @if($booking->status == '1')
                    <div class="col-12 mt-4 ">
                        <div class="d-flex align-items-center gap-2">
                            <a href="{{route('user.accept_quote',$booking->id)}}" class="default-btn"><span>Accept</span></a>
                            <a href="{{route('user.cancel_quote',$booking->id)}}" role="button" class="cancel-order mt-0">Reject</a>
                        </div>
                    </div>
                    @endif
                    @if($booking->status == '3')
                    @if($booking->service_id != 1 && $booking->service_id != 2)
                    <div class="col-12 mt-4 ">
                        <div class="d-flex align-items-center gap-2">
                            <a href="{{route('user.pay_quote',$booking->id)}}" class="default-btn"><span>Pay Now ( {{config('global.default_currency_code')}} {{$booking->total}})</span></a>
                        </div>
                    </div>
                    @endif
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End Wishlist Area -->


@section('script')
    <script type="text/javascript">
        $(document).ready(function() {
                $('select').niceSelect();
                });
    </script>

    @if(session('response'))
        <script>

                Swal.fire(
                    'Submitted!',
                    '{{ session('response') }}',
                    'success'
                );

        </script>
    @endif
    @if(session('fail'))
        <script>

                Swal.fire(
                    'Already added.',
                    '{{ session('fail') }}',
                    'fail'
                );

        </script>
    @endif

@endsection

