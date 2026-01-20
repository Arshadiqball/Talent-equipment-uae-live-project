@extends('frontend.homepage_layouts.content')

@section('content')
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css" />
<!-- Start Page Title Area -->
<div class="page-title-area">
    <div class="container">
        <div class="page-title-content">
            <h1>{{$title}}</h1>
            <ul>
                <li><a href="{{route('home')}}">Home</a></li>
                <li>{{$title}}</li>
            </ul>
        </div>
    </div>
</div>
<!-- End Page Title Area -->
@if($slug == 'veterinary')
<input type="hidden" value="{{ route('user.get_doctor_timeslots') }}" id="timeslots_url" name="timeslots_url">
@endif
@if($slug == 'pets-grooming')
<input type="hidden" value="{{ route('user.get_groomer_timeslots') }}" id="timeslots_url" name="timeslots_url">
@endif

@if($slug == 'boarding-services' || $slug == 'day-care-reservations')
<input type="hidden" value="{{ route('user.get_vendor_avaiability') }}" id="timeslots_url" name="timeslots_url">
@endif

<!-- Start Checkout Area -->
<div class="checkout-area ptb-100 veterinary-area">
    <div class="container">
        <!-- <div class="user-actions">
            <span>Returning customer? <a href="profile-authentication.html">Click here to login</a></span>
        </div> -->
        <form method="POST" class="form-service_checkout_form service_checkout_form" id="service_checkout_form">
        @csrf
        <input type="hidden" value="{{ route('user.service_checkout_submit') }}" id="send_url" name="send_url">
        <input type="hidden" value="{{ $slug }}" id="slug" name="slug">
            <div class="row">
                <div class="col-12 mb-4">
                    @if(!empty($service_description))
                        <?php echo $service_description->desc_en; ?>
                    @endif
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="billing-details">
                        
                        <h3><span>Provide details</span></h3>
                        <div class="row">
                            <!-- <div class="col-lg-6 col-md-6">
                                <div class="form-group">
                                    <label>First name <span class="required">*</span></label>
                                    <input type="text" class="form-control">
                                </div>
                            </div>
                            <div class="col-lg-6 col-md-6">
                                <div class="form-group">
                                    <label>Last name <span class="required">*</span></label>
                                    <input type="text" class="form-control">
                                </div>
                            </div> -->
                            <div class="col-lg-12 col-md-12">
                                <div class="form-group custom-select-design">
                                    <label>Select your Pet</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="pet_ids"  class="form-select js-example-basic-single chnage_pet_ids">
                                        <option value="">Select your Pet</option>
                                        @foreach($my_pets as $pet)
                                        <option value="{{$pet->id}}">{{$pet->name}}</option>
                                        @endforeach
                                      </select>
                                </div>
                                <div class="form-group add-pet">
                                    <a href="{{route('user.add_pet')}}"><span class="add-plus"><svg xmlns="http://www.w3.org/2000/svg" height="1em" viewBox="0 0 448 512"><path d="M256 80c0-17.7-14.3-32-32-32s-32 14.3-32 32V224H48c-17.7 0-32 14.3-32 32s14.3 32 32 32H192V432c0 17.7 14.3 32 32 32s32-14.3 32-32V288H400c17.7 0 32-14.3 32-32s-14.3-32-32-32H256V80z"/></svg></span> Add Pets</a>
                                </div>
                            </div>
                            <div class="col-lg-12 col-md-12">
                                @if($slug == 'veterinary')
                                <div class="form-group">
                                    <label>Select Appointment type</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="appointment_type" class="form-select appointment-type">
                                        <option value="">Select Appointment type</option>
                                        @foreach($appointment_types as $type)
                                        <option value="{{$type->id}}">{{$type->name}}</option>
                                        @endforeach
                                      </select>
                                </div>
                                @endif
                                @if($slug == 'pets-grooming')
                                <div class="form-group">
                                    <label>Select Service type</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="grooming_service" class="form-select grooming_service_select">
                                        <option value="">Select Service type</option>
                                        @foreach($grooming_types as $type)
                                        <option value="{{$type->id}}">{{$type->name}}</option>
                                        @endforeach
                                      </select>
                                </div>
                                @endif
                            </div>
                                @if($slug == 'day-care-reservations')
                                    <div class="col-lg-12 col-md-12">
                                @elseif($slug == 'boarding-services')
                                    <div class="col-lg-6 col-md-6">
                                @else
                                    <div class="col-lg-6 col-md-12 dates_clender">
                                @endif
                                @include('frontend.partials.services.dates')
                            </div>
                            <div class="col-lg-6 col-md-12 slots_selection_drop_down">
                                @include('frontend.partials.services.time')
                            </div>

                            @if($slug == 'veterinary')
                                <div class="col-lg-12 col-md-12 doctor_selection">
                                    @include('frontend.partials.services.doctors')
                                </div>
                            @endif
                            @if($slug == 'pets-grooming')
                                <div class="col-lg-12 col-md-12 doctor_selection">
                                    @include('frontend.partials.services.groomers')
                                </div>
                            @endif

                            @if($slug == 'boarding-services' || $slug == 'day-care-reservations')
                                @if($slug == 'boarding-services')
                                <div class="col-lg-6 col-md-12">
                                    @include('frontend.partials.services.pickup_dates')
                                </div>
                                @endif
                                <div class="col-lg-6 col-md-12 pickup_slots_selection_drop_down">
                                    @include('frontend.partials.services.pickup_time')
                                </div>

                                <div class="col-lg-12 col-md-12">
                                    <div class="form-group">
                                        <div class="form-check form-switch togglebtn togglebtn-custom"> 
                                            <input class="form-check-input" name="select_food" type="checkbox" role="switch" id="flexSwitchCheckChecked">
                                            <label class="form-check-label" for="flexSwitchCheckChecked">Select Food</label>
                                            <div class='input-group w-100 custom-select-design' style="display: none;">
                                                <!-- <input type='text' class="form-control" placeholder="Add Food" /> -->
                                                <select name="food_ids[]"  class="form-select food_multiple w-100" multiple data-placeholder="Select Food">
                                                    <!-- <option value="">Select Food</option> -->
                                                    @foreach($food as $f_row)
                                                    <option value="{{$f_row->id}}">{{$f_row->name}}</option>
                                                    @endforeach
                                                  </select>

                                                  <div class="form-check-custom p-0 mt-2"> 
                                                    <!-- <input class="form-check-input" name="no_in_the_list" type="checkbox" id="flexSwitchCheckChecked_not_in_list">
                                                    <label class="form-check-label" for="flexSwitchCheckChecked_not_in_list">Not In The List</label> -->
                                                    <div class="form-groupz">
                                                        <input type="checkbox" class="checkbox_custom" name="no_in_the_list" type="checkbox" id="flexSwitchCheckChecked_not_in_list" onclick='toggleDelbox();'>
                                                        <label for="flexSwitchCheckChecked_not_in_list">Not In The List</label>
                                                        <div class='input-group mt-2' id="input-group-div" style="display: none;">
                                                            <!-- <input type='text' class="form-control" placeholder="Add Food" /> -->
                                                            <input type='text' class="form-control food_text d-block" name="food" placeholder="Add Food" />
                                                        </div>
                                                    </div>
                                                    
                                                  </div>

                                            </div>
                                          </div>
                                    </div>
                                </div>
                                <div class="col-lg-12 col-md-12">
                                    <div class="form-group">
                                        <div class="form-check form-switch togglebtn"> 
                                            <input class="form-check-input" name="select_feeding" type="checkbox" role="switch" id="flexSwitchCheckChecked_feed">
                                            <label class="form-check-label" for="flexSwitchCheckChecked_feed">Select Feeding Schedule</label>
                                            <div class='input-group custom-select-design' style="display: none;">
                                                <!-- <input type='text' class="form-control" placeholder="Add Food" /> -->
                                                <select name="feeding_schedule" class="form-select w-100 custom-select">
                                                    <option value="">Select Feeding Schedule</option>
                                                    @foreach($feeding_schedules as $s_row)
                                                    <option value="{{$s_row->id}}">{{$s_row->name}}</option>
                                                    @endforeach
                                                  </select>
                                            </div>
                                          </div>
                                    </div>
                                </div>
                                <div class="col-lg-12 col-md-12">
                                    <div class="form-group">
                                        <div class="form-check form-switch togglebtn"> 
                                            <input class="form-check-input" name="select_medication" type="checkbox" role="switch" name="specific_medication_needed" id="flexSwitchCheckChecked_med">
                                            <label class="form-check-label" for="flexSwitchCheckChecked_med">Medication Required?</label>
                                            <div class='input-group' style="display: none;">
                                                <input type='text' class="form-control" name="medicine_instructions" placeholder="Enter medication details" />
                                            </div>
                                          </div>
                                    </div>
                                </div>
                                <div class="col-lg-12 col-md-12">
                                    <div class="form-group">
                                        <label>Add Additional Note Here</label>
                                        <textarea class="form-control" cols="30" rows="6" name="notes" placeholder="Enter your note here."></textarea>
                                    </div>
                                </div>
                                <div class="col-lg-12 col-md-12">
                                    <div class="form-group custom-select-design">
                                        <!-- <label>Rooms preferance</label> -->
                                        <label>Curate Suite Type</label>
                                        <select name="room_id" class="form-select custom-select">
                                            <option value="">Select Suite Type</option>
                                            @foreach($cage_types as $r_row)
                                            <option value="{{$r_row->id}}">{{$r_row->name}}</option>
                                            @endforeach
                                          </select>
                                    </div>
                                </div>
                            @endif

                            <div class="col-lg-12 col-md-12">
                                <div class="form-check form-check-square">
                                    <input class="form-check-input" type="checkbox" name="is_confirmed" id="remember-me">
                                    <label class="form-check-label" for="remember-me">I accept the <a href="{{route('cms_pages','terms')}}" class="bold_underline_a" target="_blank">Terms and Conditions</a> of HOP</label>
                                </div>
                            </div>
                            <!-- <div class="col-lg-12 col-md-12">
                                <div class="form-check">
                                    <input type="checkbox" class="form-check-input" id="checkme">
                                    <label class="form-check-label" for="checkme">Save this information for next time</label>
                                </div>
                            </div> -->
                        </div>
                        <button type="submit" class="default-btn mt-3"><span>Book Now</span></button>
                        <!-- <a href="success.html" class="default-btn mt-4"><span>Book Now</span></a> -->
                    </div>
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="img-area">
                        @if($slug == 'veterinary')
                        <img class="img" src="{{asset('homepage')}}/assets/img/veterinary.png" alt="">
                        @endif
                        @if($slug == 'pets-grooming')
                        <img class="img" src="{{asset('homepage')}}/assets/img/pets-grooming.svg" alt="">
                        @endif
                        @if($slug == 'boarding-services')
                        <img class="img" src="{{asset('homepage')}}/assets/images/boarding_service.svg" alt="">
                        @endif
                        @if($slug == 'day-care-reservations')
                        <img class="img" src="{{asset('homepage')}}/assets/img/day-care-reservation.svg" alt="">
                        @endif
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
<!-- End Checkout Area -->

@endsection
@section("script")
<script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.full.min.js"></script>
<script type="text/javascript">
        
 $(".date-picker").flatpickr({
        dateFormat: "d-m-Y",
         minDate: "today",
     });

    // $('.timepicker').timepicker({
    //     timeFormat: 'h:mm p',
    //     interval: 30,
    //     dynamic: true,
    //     dropdown: true,
    //     scrollbar: true
    // });
    $(document).ready(function() {
        $('.food_multiple').select2({
            placeholder:'Select Food'
        });
    });

    function toggleDelbox(){
        var dgcbt = document.getElementById("flexSwitchCheckChecked_not_in_list")
        if(dgcbt.checked){
        document.getElementById("input-group-div").style.display = "block";
        } else {
            document.getElementById("input-group-div").style.display = "none";
    }
    }
    
    // $(document).ready(function() {
    //     $('.custom_nice_select').niceSelect();
    // });
    let lv = $('.nice-select .current').text();
        if(lv=="Not in the list"){
            console.log("True");
        }
</script>

@endsection