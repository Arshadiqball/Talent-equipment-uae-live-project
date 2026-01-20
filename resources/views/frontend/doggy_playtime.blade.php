@extends('frontend.homepage_layouts.content')

@section('content')

<!-- Start Page Title Area -->
<div class="page-title-area">
    <div class="container">
        <div class="page-title-content">
            <h1>Doggy playtime</h1>
            <ul>
                <li><a href="{{route('home')}}">Home</a></li>
                <li>Doggy playtime</li>
            </ul>
        </div>
    </div>
</div>
<!-- End Page Title Area -->

<input type="hidden" value="{{ route('user.doggy_slots_by_date') }}" id="doggy_slots_by_date" name="doggy_slots_by_date">

<!-- Start Checkout Area -->
<div class="checkout-area ptb-100 veterinary-area">
    <div class="container">
        <!-- <div class="user-actions">
            <span>Returning customer? <a href="profile-authentication.html">Click here to login</a></span>
        </div> -->
       <form method="POST" class="form-doggy_checkout_form doggy_checkout_form" id="doggy_checkout_form">
        @csrf
        <input type="hidden" value="{{ route('user.doggy_checkout_submit') }}" id="send_url" name="send_url">
            <div class="row">
                <div class="col-lg-6 col-md-12">
                    <div class="billing-details">
                        <h3><span>Provide details</span></h3>
                        <div class="row">
                            <div class="col-lg-12 col-md-12">
                                <div class="form-group">
								    <label>Select your Pet</label>
                                    <!-- <input type="text" class="form-control"> -->
                                    <select name="pet_ids[]" class="form-select js-example-basic-single petid" >
                                        <option value="">Select your Pet</option>
                                        @foreach($my_pets as $pet)
                                        <option value="{{$pet->id}}">{{$pet->name}}</option>
                                        @endforeach
                                      </select>
                                </div>
                            </div>
                            <div class="col-lg-12 col-md-12">
                                <div class="form-group">
								    <label class="mb-0">Select Date</label>
                                    <div class='input-group date' >
                                       <input type='text' class="form-control change_date" name="date" value="{{isset($dates->dates_only[0]) ? date('d-m-Y',strtotime($dates->dates_only[0])) :''}}" id='basicDate' />
                                       <!-- <span class="input-group-addon">
                                       <span class="glyphicon glyphicon-calendar">dvvsdvd</span>
                                       </span> -->
                                    </div>
                                 </div>
                            </div>

                            

                            <div class="col-lg-12 col-md-12">
                                <div class="form-group">
								    <label>Select Slot</label>
                                    <div class="slots-container" id="slots">
                                        @if($slots)
                                            @include('frontend.partials.doggyplay_time_slots')
                                        @endif
                                    </div>
                                    <ul class="indicat">
                                        <li class="item">
                                            <span class="clr" style="background: #D9D9D9;"></span>
                                            Filled Slots
                                        </li>
                                        <li class="item">
                                            <span class="clr" style="border: 1px solid #D9D9D9;"></span>
                                            Available Slots
                                        </li>
                                        <li class="item">
                                            <span class="clr" style="background: #A4CB39;"></span>
                                            Selected
                                        </li>
                                    </ul>
                                </div>
                            </div>

                               
                            <div class="col-lg-12 col-md-12">
                                <div class=" d_price_label ">
                                    <label class="" for="">Price Per Slot: {{config('global.default_currency_code')}}   
                                        <span class="d_price_per_slot">{{$slots->price??0}}</span>
                                        <span class="total_price_label d-none" for="">
                                        | 
                                            Total Price: 
                                            <span class="d_price_multiple"></span>
                                            {{config('global.default_currency_code')}} 
                                            <span class="d_price_total">0</span>
                                        </span>

                                    </label>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="default-btn "><span>Book Now</span></button>
                        <!-- <a href="#" class="default-btn mt-4"><span>Book Now</span></a> -->
                    </div>
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="img-area">
                        <img class="img" src="{{asset('homepage')}}/assets/img/services/doggy-playtime.png" alt="">
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
<!-- End Checkout Area -->


@endsection
@section("script")

<script type="text/javascript">
        // $('#datetimepicker1').datetimepicker();
        $("#basicDate").flatpickr({
            enable: @json(isset($dates->dates_only) ? $dates->dates_only : []),
            dateFormat: "d-m-Y",
            // inline: true,
            // defaultDate: [],
            minDate: "today",
            // dateFormat: "d-M-Y",
        });
        $(".petid").change(function(){ 

  $('.change_date').change();
});
        
</script>

@endsection