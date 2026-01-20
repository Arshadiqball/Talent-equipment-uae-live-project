@extends('frontend.homepage_layouts.content')

@section('content')

<!-- Custom Breadcrumb Starts here -->


<style>
    .payment-wrapper-option{
        border-top: 0;
        border-bottom: 0;
        border-left: 2px solid #FF08C9;
        border-right: 2px solid #00AEFF;
        border-radius: 10px;
    }
</style>

<section class="ptb--40 breadcrumb">
    <div class="container">
        <div class="row align-items-center">
            <div class="row align-items-center">
                <div class="col-lg-6 col-md-6 col-12">
                    <!-- <h5 class="title text-center text-md-start page_heading">{{$dining->title}}</h5> -->
                    <h5 class="title text-center text-md-start page_heading">Book Your Experience</h5>
                </div>
                <div class="col-lg-6 col-md-6 col-12">
                    <ul class="breadcrumb-list">
                       <!--  <li class="item"><a href="{{route('home_page')}}">Home</a></li>
                        <li class="separator"><i class="fa-solid fa-angle-right"></i></li> -->
                        <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                        <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                        <li class="item"><a href="{{route('experience',$dining->id)}}">Experience</a></li>
                        <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                        <li class="item current page_heading">Book Your Experience</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Custom Breadcrumb Ends here -->

<!-- Checkout Details Starts Here -->
<section class="pt-3 pt-lg-5 pb-5 section-gapTop checkout-page">
    <div class="container">
        <form action="" method="get" id="checkout">
        </form>
        <form method="POST" class="form-checkout checkout-form" id="checkout-form">
        @csrf
        <input type="hidden" value="{{isset($data['waiting']) ? $data['waiting'] : $dining->guests_booking}}" id="max_booking" name="max_booking">
        <input type="hidden" value="{{$dining->chef_id}}" id="chef_id" name="chef_id">
        @if($User)
        <input type="hidden" value="{{ $User->first_name .' '.$User->last_name }}" id="name" name="name">
        <input type="hidden" value="{{ $User->age }}" id="age" name="age">
        <input type="hidden" value="{{ $User->email }}" id="email" name="email">
        <input type="hidden" value="{{ $User->gender }}" id="gender" name="gender">
        @else
        <input type="hidden" value="" id="name" name="name">
        <input type="hidden" value="18" id="age" name="age">
        <input type="hidden" value="Male" id="gender" name="gender">
        @endif

        

        <input type="hidden" value="0" id="treet" name="treet">
        <input type="hidden" value="1" id="joining" name="joining">
        <input type="hidden" value="0" id="is_waiting" name="is_waiting">
        <input type="hidden" value="1" id="is_accept" name="is_accept">
        <input type="hidden" value="" id="deep_linking" name="deep_linking">

        <input type="hidden" value="0" id="waiting_users" name="waiting_users">
        @if(isset($data['confirm_number']))
        <input type="hidden" value="{{ $data['confirm_number'] }}" id="confirm_number" name="confirm_number">
        @endif


        <input type="hidden" value="{{ route('user.ajax.checkout',$dining->id) }}" id="send_url" name="send_url">
        <input type="hidden" value="{{ route('user.experience_dates',['id'=>$dining->id]) }}" id="experience_dates" name="experience_dates">
        <input type="hidden" value="{{ route('user.get_summary_url',['id'=>$dining->id]) }}" id="get_summary_url" name="get_summary_url">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <div class="booking-date-time">
                        <div class="col-12">
                            <div class="select-booking-date">
                                <div class="form-group-custom border-splidu">
                                    <label for="">Select your dining date</label>
                                    <select name="month" class="nice-select" id="month" class="mt-2"  form="checkout"  @if(!isset($data['confirm_number'])) onchange="$('#checkout').submit()" @endif >
                                        @foreach($data['months'] as $m_key => $month)
                                        <option value="{{$month}}" {{Request::get("month") == $month ? 'selected' : '' }} >{{$month}}</option>
                                        @endforeach
                                    </select>
                                    <div class="select-date mt-4">
                                        <input type="hidden" name="date" id="date_selected" value="{{isset($data['dining_date']) ? $data['dining_date'] : ''}}" />
                                        <input type="hidden" id="select_seat"  />
                                        @foreach($data['dates'] as $m_key => $date)
                                            @if(Request::get("month") == date('F-Y',strtotime($date['dates'])) )
                                            <a href="javascript:Void(0);" class="badge badge-pill @if(!isset($data['confirm_number'])) change_date @endif {{isset($data['selected']) && $data['selected'] ? 'active' : '' }}
                                            {{isset($data['first_date']) && $data['first_date'] == $date['dates'] ? 'active' : '' }}
                                            " id="badge_pill_{{$date['dates']}}"  onclick="choose_badge_pill('{{$date["dates"]}}')">{{ date('d',strtotime($date['dates'])) }}</a>
                                            @endif
                                        @endforeach
                                    </div>
                                </div>
                                <div class="form-group-custom mt-4 border-splidu">
                                    <label for="">Select Your Time Slot</label>
                                    <input type="hidden" name="time" class="time_slots_input" value="{{$data['time']}}">
                                    <a href="javascript:Void(0);" class="time-slot mt-2 time_slots_html">{{$data['time']}}</a>
                                </div>

                                
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 mb-4" id="slots">

                    @include('frontend.partials.checkout_slots')
                </div>
                <div class="col-lg-4 mb-4" >
                    <div class="checkout-billing">
                        <div class="promocode-checkout mb-4 border-splidu">
                            <div class="section-title mb-2">
                                <h4>Add Promo Code </h4>
                            </div>
                            <div class="promocode-checkout-form">
                                <input type="text" name="" placeholder="Enter Your code here....." class="promocode">
                                <input type="hidden" name="promo_code" placeholder="Enter Your code here....." class="apply_code_input">
                                <button type="button" class="btn-custom apply_code">Apply</button>
                                <button type="button" class="btn-custom remove_code d-none">Change</button>
                            </div>
                        </div>
                        
                        <div class="payment-wrapper-option">
                            <div class="section-title mb-2">
                                <h4>PAY USING WALLET</h4>
                            </div>
                            <h5 class="pink-color">WALLET BALANCE <span class="text-uppercase"></span> ({{config('global.default_currency_code')}} {{ isset($UserWallet->balance) ? number_format($UserWallet->balance,2) : 0.00}}) </h5>
                            <p>You can make a partial or full payment by using available Wallet Tokens.</p>
                            <div class="promocode-checkout-form border-0 d-block">
                                <input type="number" name="" class="wallet_amount mt-2 mb-3" placeholder="Enter the amount from wallet"  style="border-bottom: 1px solid #77787E; width: 100%;">
                                <input type="hidden" name="wallet_balance" class="checkout-wallet-amount mt-2 mb-3">
                                <br>
                                @if(!Auth::user())
                                <button type="button" class="btn-custom d-block" data-bs-toggle="modal" data-bs-target="#login_first" style="padding: 10px 46px; margin-left: auto;">Add</button>
                                @else
                                <button type="button" class="btn-custom add_wallet_ballance d-block" style="padding: 10px 46px; margin-left: auto;">Add</button>
                                @endif
                                <button type="button" class="btn-custom remove_wallet_ballance d-block d-none" style="padding: 10px 46px; margin-left: auto;">Change</button>
                            </div>
                        </div>
                        <div class="mt-4" id="checkout_summary">
                            @include('frontend.partials.checkout_summary')
                        </div>
                        @if(!Auth::user())
                            <div class="border-splidu login-checkout-btns mt-4">
                                <a href="{{route('login',['link'=>url()->full()])}}" style="width: 210px; text-align: center;" class="btn-custom btn-padding">Login/Register</a>
                                <div class="divider-btns">or</div>
                                <a href="javascript:Void();" style="width: 220px; text-align: center;" class="btn-custom btn-padding" data-bs-toggle="modal" data-bs-target="#guestinfo">Continue as Guest</a>
                            </div>
                        @endif

                        <div class="border-splidu guest-details label_guest_details mt-4 d-none">
                            <h3>Guest Details</h3>
                            <div class="guest-details-info">
                                <h6><label for=""> First Name :</label> <span id="label_g_first_name"></span></h6>
                                <h6><label for=""> Last Name :</label> <span id="label_g_last_name"></span></h6>
                                <h6><label for=""> Phone Number :</label> <span id="label_g_mobile"></span></h6>
                                <h6><label for=""> Email :</label> <span id="label_g_email"></span></h6>
                            </div>
                        </div>
                        <div class="mt-4 text-center @if(!Auth::user()) label_guest_details mt-4 d-none @endif">
                            <button type="submit" style="width: 210px; text-align: center;" class="btn-custom checkout-btn" >Checkout</button>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
</section>

<!-- Checkout Details Ends Here -->

<!-- Modal -->

<div class="modal fade" id="guestinfo" tabindex="-1" aria-labelledby="guestinfoLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
            <div class="modal-body p-0">
                <h2 class="text-center mb-2">Guest Details</h2>
                <!-- <form action=""> -->
                <!-- </form> -->

                <div class="row">
                    <div class="col-12 mb-4">
                        <label for="">First Name *</label>
                        <input type="text" id="g_first_name" name="first_name" form="checkout-form" placeholder="Enter Your First Name">
                    </div>
                    <div class="col-12 mb-4">
                        <label for="">Last Name *</label>
                        <input type="text" id="g_last_name" name="last_name" form="checkout-form" placeholder="Enter Your Last Name">
                    </div>
                    <div class="col-md-4 col-12 mb-4">
                        <label for="" >Dial Code *</label>
                        <select name="dial_code" id="g_dial_code" class="select2-interests" form="checkout-form">
                            @foreach($data['countries'] as $country)
                            <!-- {{$country->name}} () -->
                                <option value="{{$country->dial_code}}">{{$country->dial_code}}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-8 col-12 mb-4">
                        <label for="">Mobile Number *</label>
                        <input type="number"  id="g_mobile" name="mobile" form="checkout-form" placeholder="Enter Your Mobile Number">
                    </div>
                    <div class="col-12 mb-4">
                        <label for="">Email *</label>
                        <input type="email" id="g_email" name="email" form="checkout-form" placeholder="Enter Your Email">
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn-custom w-100 text-center pt-2 pb-2 guest_info_submit_btn" >Submit</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="adddietryrestrictions" tabindex="-1" aria-labelledby="adddietryrestrictionsLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
        <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
            <div class="modal-body p-0">
                <p class="text-center text-white">Please tell the chef about your Allergens & Dietary restrictions for you and your guests.</p>
                <div class="add-dietry-restriction">
                    <h4>Dietary Restrictions*</h4>
                    <!-- <input type="text" class="form-control" data-role="tagsinput" id="deitryrestrictioninput" value="Lactose intolerance,Vegan,Keto, Diabetes" /> -->
                    <div class="select-allergens-dietaries">
                        <input type="hidden" name="scheduled_slot" id="allergen_selected" value="" />
                        <ul class="allergens-dietaries-tags">
                            @foreach($attr_data['dietary_restrictions'] as $di_key => $dietary)
                                <li>
                                    <input type="checkbox" name="c_dietaries[]" class="c_dietaries" id="checkboxlactose_dietary_selected_{{$dietary->id}}" form="checkout-form" value="{{$dietary->id}}"  />
                                    <!-- {{in_array($dietary->id,$UserDietary) ? 'checked' : ''}} -->
                                    <label for="checkboxlactose_dietary_selected_{{$dietary->id}}">{{$dietary->title}}</label>
                                </li>
                            @endforeach
                        </ul>
                    </div>
                </div>
                <div class="select-allergens-box mt-2">
                    <h4>Allergens*</h4>
                    <div class="select-allergens-dietaries">
                        <input type="hidden" name="scheduled_slot" id="allergen_selected" value="" />
                        <ul class="allergens-dietaries-tags">
                            @foreach($attr_data['allergens'] as $di_key => $allergen)
                                <li>
                                    <input type="checkbox" name="c_allergens[]" class="c_allergens" id="checkboxlactose_allergen_selected_{{$allergen->id}}" form="checkout-form" value="{{$allergen->id}}"  />
                                    <!-- {{in_array($allergen->id,$UserAllegens) ? 'checked' : ''}} -->
                                    <label for="checkboxlactose_allergen_selected_{{$allergen->id}}">{{$allergen->title}}</label>
                                </li>
                            @endforeach
                        </ul>
                    </div>
                </div>
                <div class="dislike-text mt-2">
                    <h4>Dislikes</h4>
                    <textarea name="dislike_comment" id="dislike_comment" cols="30" rows="10" form="checkout-form" placeholder="Don’t like something? Please mention"></textarea>
                </div>
                <div class="mt-4">
                    <label class="control control--checkbox">
                        I confirm that all known Allergens & Dietary restrictions have been confirmed and I absolve any claims from the chef.
                        <input type="checkbox" name="confirm_dieteries" class="c_confirm_dieteries" value="1" form="checkout-form" />
                        <div class="control__indicator"></div>
                    </label>
                </div>
                <div class="mt-4 text-center">
                    <button type="button" class="btn-custom dietry-submit-btn">Submit</button>
                </div>
            </div>
        </div>
    </div>
</div>



<!-- Thank You Modal -->
<div class="modal fade" id="add-guestlist" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
        <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
            <div class="modal-body text-center">
                <h6 class="text-center">You have the below options:</h6>
                <ul class="add-guest-list">

                    {{-- || ($dining->guests_booking > $data['available_slots']) --}}
                    <li class="{{($data['available_slots'] == 0)  ? 'grayed_out' : ''}}">
                        <input type="radio" class="guest_selection_option  " {{($data['available_slots'] == 0) ? 'disabled' : ''}} id="option1" name="add_guest_selection" form="checkout-form" value="1" data-val="book_the_available_seats" />
                        <label for="option1">Book the available seats </label>
                    </li>
                    <li class="{{$data['available_slots'] == 0 ? 'grayed_out' : ''}}">
                        <input type="radio" class="guest_selection_option " {{$data['available_slots'] == 0 ? 'disabled' : ''}} id="option2" name="add_guest_selection" form="checkout-form" value="2" data-val="book_the_available_seats_and_put_the_rest_on_the_waitlist" />
                        <label for="option2">Book the available seats and put the rest on the waitlist </label>
                    </li>
                    <li>
                        <input type="radio" class="guest_selection_option" id="option3" name="add_guest_selection" form="checkout-form" value="3" data-val="add_all_to_the_waitlist_get_notified_if_When_seats_are_available"/>
                        <label for="option3">Add all to the waitlist & get notified if/When seats are available</label>
                    </li>
                    <li>
                        <input type="radio" class="guest_selection_option" id="option4" name="add_guest_selection" form="checkout-form" value="4" data-val="explore_other_experiences" />
                        <label for="option4">Explore other experiences</label>
                    </li>
                    <input type="hidden" value="{{route('underground_dining')}}" id="underground_url">

                </ul>
                <button class="btn-custom" data-bs-dismiss="modal" aria-label="Close">Cancel</button>
            </div>
        </div>
    </div>
</div>
<!-- Thank You Modal -->
<!-- <div class="modal fade" id="profile" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true"> -->
<div class="profile modal fade" id="profile" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>Please complete your profile.</strong></h2>
        <a href="{{route('user.my_account',['link'=>url()->full()])}}" class="btn-custom invite-guest-btn">Go to profile</a>
      </div>
    </div>
  </div>
</div>
<div class="change_mobile modal fade" id="change_mobile" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>Booking for waiting users you need to add mobile in profile.</strong></h2>
        <a href="{{route('user.change-mobile',['link'=>url()->full()])}}" class="btn-custom invite-guest-btn">Add momile</a>
      </div>
    </div>
  </div>
</div>
<!-- Thank You Modal -->
<!-- <div class="modal fade" id="add_wallet_fund" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true"> -->
<div class="add_wallet_fund modal fade" id="add_wallet_fund" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">

  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>Wallet Has Not Enough Funds</strong></h2>
                <button class="btn-custom" data-bs-dismiss="modal" aria-label="Close">Ok</button>

        <!-- <a href="{{route('user.my-wallet')}}" class="btn-custom invite-guest-btn">Go to wallet</a> -->
      </div>
    </div>
  </div>
</div>

<div class="login_first modal fade" id="login_first" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">

  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>You need to login first.</strong></h2>
                <button class="btn-custom" data-bs-dismiss="modal" aria-label="Close">Ok</button>

        <!-- <a href="{{route('user.my-wallet')}}" class="btn-custom invite-guest-btn">Go to wallet</a> -->
      </div>
    </div>
  </div>
</div>


<form method="POST" action="{{ route('user.redirect_payment') }}" class="form-redirect_payment redirect_payment" id="redirect_payment">
    @csrf
    @php
    $url = url()->full();
    if(!Auth::user()){
        $url = url()->full().'&guest_=1';

    }
    @endphp
    <input type="hidden" value="{{$url}}" id="checkout_url" name="checkout_url">
    <input type="hidden" value="" id="ref_id" name="ref_id">
</form>

<div class="redirect_payment_model modal fade" id="redirect_payment_model" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>Redirecting for payment ...</strong></h2>
      </div>
    </div>
  </div>
</div>


<!-- Thank You Modal -->
<div class="purchase-thankyou modal fade" id="purchase-thankyou" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
<!-- <div class="modal fade" id="purchase-thankyou" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true"> -->
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
    <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
      <div class="modal-body text-center pb-0">
        <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
        <h2 class="pink-color mb-2"><strong>Thank You</strong></h2>
        <p class="text-white">Your Booking Has Been Confirmed.</p>
        @php
            $invite_route = 'javascript:Void(0);';
            $calender_route = 'javascript:Void(0);';

            $order = '';
            if(Request::get('order')){
                $order = '#'.Request::get('order');
                $invite_route = route('user.invite_guests',Request::get('order'));
                $calender_route = route('save_event_to_calender',['ConfirmNumber'=>Request::get('order'),'link'=>url()->full().'&add=c']);
            }
        @endphp
        <input type="hidden" id="calender_add" value="{{Request::get('add')}}">
        <div class="booking-success-info">
            <p class="text-white mb-1">Booking  No :</p>
            <h2 class="mb-0" id="order_number" >{{$order}}</h2>
        </div>
        @if(Auth::user())
        <a href="{{$invite_route}}" id="invite_guest" class="btn-custom invite-guest-btn">Invite Guest</a>
        @endif
        <a href="{{ $calender_route}}" id="calender_route" class="btn-custom invite-guest-btn"> <i class="fa fa-calendar"></i> Add to Calender </a>
        <a href="javascript:Void();" onclick="loadShareModal({{$dining->id}},'dining')" class="btn-custom invite-guest-btn">
            <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg" width="20" alt="" />
        </a>
      </div>
    </div>
  </div>
</div>

<!-- Share Modal -->
        <div class="share-modal-wrapper modal fade" id="shareModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content share-wrapper">
                    <button class="btn-closemodal" data-bs-dismiss="modal"><i class="bx bx-x"></i></button>
                    <div class="modal-header share-area">
                        <h5 class="modal-title">Share</h5>
                    </div>
                    <div class="modal-body">
                        <ul class="social-share-default">
                            <li>
                                <a href="#" id="share-on-facebook">
                                    <span class="icon"><i class="fa-brands fa-facebook-f"></i></span><span
                                        class="text">Facebook</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-twitter">
                                    <span class="icon"><i class="fa-brands fa-twitter"></i></span><span
                                        class="text">Twitter</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-linkedin">
                                    <span class="icon"><i class="fa-brands fa-linkedin-in"></i></span><span
                                        class="text">Linkedin</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-whatsapp">
                                    <span class="icon"><i class="fa-brands fa-whatsapp"></i></span><span
                                        class="text">Whatsapp</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="copy-link">
                                    <span class="icon"><i class="fa-regular fa-copy"></i></span><span
                                        class="text">Copy Link</span>
                                </a>
                            </li>
                            <!-- <li>
                                <a href="#" id="copy-link">
                                    <span class="icon"><i class="fa-brands fa-instagram"></i></span><span
                                        class="text">Instagram</span>
                                </a>
                            </li> -->
                        </ul>

                    </div>
                    <input type="url" name="copy_link" class="form-control" readonly id="copy_link">
                </div>
            </div>
        </div>

@endsection
@section("script")
<script type="text/javascript">
        $(window).on('load', function () {
            @if(session('response'))
                    Swal.fire(
                        'Submitted!',
                        '{{ session('response') }}',
                        'success'
                    );
            @endif
            @if(session('fail'))
                    Swal.fire(
                        'Already added.',
                        '{{ session('fail') }}',
                        'fail'
                    );
            @endif

            @if(Request::get('order'))
                $("#purchase-thankyou").modal("show");
            @endif

            @if(Request::get('order'))
                update_clavertap("{{Request::get('order')}}" , "{{Request::get('guest_')}}");
            @endif
        });

        function update_clavertap(order,guest_) {
            console.log(order,guest_);
            var url = "{{route('user.get_data_for_clavertap_sdk')}}";
            var data = {
                "_token": "{{ csrf_token() }}",
                "confirm_number": order,
                "guest_": guest_
            };
            $.ajax({
                url: url,
                type: "POST",
                data: data,
                success: function (Response) {
                    if (Response.status) {
                        if(Response.data.guest_user == 1){
                            clevertap.onUserLogin.push({
                                "Site": {
                                    "Name": Response.data.name,            // String
                                    "Identity": Response.data.user_id,              // String or number
                                    "Email": Response.data.email,         // Email address of the user
                                    "Phone": Response.data.dial_code+""+Response.data.mobile,
                                    "Gender": 'M',                     // Can be either M or F
                                }
                            });
                        }
                        if(Response.data.clavertap_count == 1){
                            if(Response.data.confirm_number){
                                clevertap.event.push("Confirm waiting seats", {
                                    "confirm_number" : Response.data.confirm_number,
                                    "dining_id" : Response.data.dining_id,
                                    "date" : Response.data.date,
                                    "time" : Response.data.time,
                                    "booked_seats" : Response.data.booked_seats,
                                    "chef_comments" : Response.data.chef_comments,
                                    "payment_type" : "1",
                                    "payment_status" : "PAID",
                                    "promo_code" : Response.data.promo_code,
                                    "wallet_balance" : Response.data.wallet_balance,
                                    "partial_payment" : Response.data.partial_payment == 1 ? 1 : 0,
                                    "subtotal" : Response.data.total,
                                    "discount" : Response.data.discount,
                                    "total" : Response.data.total,
                                    "waiting_users": Response.data.waiting_users,
                                    "transaction_id": Response.data.transaction_id,
                                });
                            }else{
                                clevertap.event.push("Booking", {
                                    "dining_id" :Response.data.dining_id,
                                    "date" : Response.data.date,
                                    "time" : Response.data.time,
                                    "booked_seats" : Response.data.booked_seats,
                                    "chef_comments" : Response.data.chef_comments,
                                    "payment_type" : "1",
                                    "payment_status" : Response.data.booked_seats == 0 ? 'UNPAID' :"PAID",
                                    "promo_code" : Response.data.promo_code,
                                    "wallet_balance" : Response.data.wallet_balance,
                                    "partial_payment" : Response.data.partial_payment == 1 ? 1 : 0,
                                    "subtotal" : Response.data.total,
                                    "discount" : Response.data.discount,
                                    "total" : Response.data.total,
                                    "waiting_users": Response.data.waiting_users,
                                    "transaction_id": Response.data.booked_seats == 0 ? '' : Response.data.transaction_id,
                                    "treet":0,
                                    "is_waiting":Response.data.is_waiting ? 1 : 0,
                                    "name":Response.data.name,
                                    "age": Response.data.age,
                                    "gender":Response.data.gender,
                                    "joining":Response.data.joining,
                                    "dietaries": Response.data.c_dietaries,
                                    "allergens": Response.data.c_allergens,
                                    "is_accept": Response.data.is_accept,
                                    "dislike_comment":Response.data.dislike_comment,
                                    "deep_linking":Response.data.deep_linking
                                });
                            }
                        }
                    }
                }
            });
        }

       $(".checkout-wallet-amount").on('change',function(){
            $(".add_wallet_ballance").click();
        });

        function loadShareModal(id,type) {
            $('#copy_link').hide();
            var url = "{{route('user.share-on-social-media')}}";
            var data = {
                "_token": "{{ csrf_token() }}",
                "id": id,
                "type": type
            };
            $.ajax({
                url: url,
                type: "POST",
                data: data,
                success: function (response) {
                    console.log(response);
                    if (response.status) {
                        $("#share-on-facebook").attr("href", response.urls.facebook);
                        $("#share-on-twitter").attr("href", response.urls.twitter);
                        $("#share-on-linkedin").attr("href", response.urls.linkedin);
                        $("#share-on-whatsapp").attr("href", response.urls.whatsapp);
                        $("#copy_link").val(response.urls.url);

                        $("#shareModal").modal("show");
                    }
                }
            });
        }


        $("#copy-link").click(function () {
            var copyText = document.getElementById("copy_link");
            $(copyText).show();
            copyText.select();
            // copyText.setSelectionRange(0, 99999)
            document.execCommand("copy");
            Swal.fire({
                position: 'top-end',
                icon: 'success',
                title: 'Link Copied to Clipboard',
                toast: true,
                showConfirmButton: false,
                timer: 1500
            })
        });


        $(document).ready(function() {
            $("#g_dial_code").select2({
                dropdownParent: $("#guestinfo")
            });
        });


                

</script>
@endsection