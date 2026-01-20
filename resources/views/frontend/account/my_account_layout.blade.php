@extends('frontend.homepage_layouts.content')

@section('content')

<style>
    .products-grid-sec .item{
        height: auto;
    }
    .qty-wrap button:first-child{
        background: #dc3545;
        color: #fff;
    }
    
/* contact widget */
.main-footer .contact-widget {}
.main-footer .contact-widget p {
    font-size: 16px;
    color: #BABABA;
}
.main-footer .social-links {
    position: relative;
    margin-top: 30px;
}
.main-footer .social-links li {
    display: inline-block;
    margin-right: 10px;
}
.main-footer .social-links li a {
    width: 55px;
    min-width: 55px;
    height: 55px;
    line-height: 55px;
    text-align: center;
    background: #EC4760;
    font-size: 22px;
    color: #fff;
    border-radius: 50%;
    transform: rotate(0deg);
	transition: all 500ms ease;
	    display: flex;
    align-items: center;
    justify-content: center;
}
.main-footer .social-links li:hover a svg {
    color: #1B4962;
    transform: rotate(360deg);
    transition: all 500ms ease;
}

/* help */
.main-footer .help {}
.main-footer .help h4 {
    font-size: 18px;
    color: #EC4760;
    font-weight: 700;
    margin-bottom: 15px;
}
.main-footer .help p {
    color: #BABABA;
}

.main-footer .list-address li svg {
    font-size: 16px;
    color: #EC4760;
    margin-right: 10px;
}
.main-footer .number{
        display: flex;
    align-items: center;
}

.main-footer .number svg {
    color: #fff;
    width: 37px;
    height: 37px;
    line-height: 37px;
    background: #EC4760;
    text-align: center;
    margin-right: 18px;
    padding: 12px;
}

</style>

    <!-- Page Banner -->
    <section class="page-banner">
        <div class="anim-icons">
            <span class="icon shape-1 wow fadeInLeft animated" data-wow-delay="800ms" style="visibility: visible; animation-delay: 800ms; animation-name: fadeInLeft;"><img src="{{asset('web_assets/assets/images/shape/banner-shape-1.png')}}" alt=""></span>
            <span class="icon shape-2 wow fadeInRight animated" data-wow-delay="800ms" style="visibility: visible; animation-delay: 800ms; animation-name: fadeInRight;"><img src="{{asset('web_assets/assets/images/shape/banner-shape-1.png')}}" alt=""></span>
        </div>
        <div class="image-layer lazy-image" data-bg="url('{{asset('web_assets/assets/images/background/banner-bg.jpg')}}')"></div>
        <div class="bottom-rotten-curve alternate"></div>
        <div class="auto-container">
            <h1>My Account</h1>
            <ul class="bread-crumb clearfix">
                <li><a href="{{url('/')}}">Home</a></li>
                <li class="active">My Account</li>
            </ul>
        </div>
    </section>
    <!-- End Page Banner -->
        <!-- Sidebar Page Container -->
        <section class="sidebar-page-container">
            <div class="auto-container">

                <!-- <div class="row">
                    <div class="col-3">
                      <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                        <button class="nav-link active" id="v-pills-home-tab" data-toggle="pill" data-target="#v-pills-home" type="button" role="tab" aria-controls="v-pills-home" aria-selected="true">Home</button>
                        <button class="nav-link" id="v-pills-profile-tab" data-toggle="pill" data-target="#v-pills-profile" type="button" role="tab" aria-controls="v-pills-profile" aria-selected="false">Profile</button>
                        <button class="nav-link" id="v-pills-messages-tab" data-toggle="pill" data-target="#v-pills-messages" type="button" role="tab" aria-controls="v-pills-messages" aria-selected="false">Messages</button>
                        <button class="nav-link" id="v-pills-settings-tab" data-toggle="pill" data-target="#v-pills-settings" type="button" role="tab" aria-controls="v-pills-settings" aria-selected="false">Settings</button>
                      </div>
                    </div>
                    <div class="col-9">
                      <div class="tab-content" id="v-pills-tabContent">
                        <div class="tab-pane fade show active" id="v-pills-home" role="tabpanel" aria-labelledby="v-pills-home-tab">...</div>
                        <div class="tab-pane fade" id="v-pills-profile" role="tabpanel" aria-labelledby="v-pills-profile-tab">...</div>
                        <div class="tab-pane fade" id="v-pills-messages" role="tabpanel" aria-labelledby="v-pills-messages-tab">...</div>
                        <div class="tab-pane fade" id="v-pills-settings" role="tabpanel" aria-labelledby="v-pills-settings-tab">...</div>
                      </div>
                    </div>
                  </div> -->

                <div class="row">
                    
                    <div class="col-xl-4 col-sm-12">
                        <aside class="sidebar">
                           
                           <!-- Post Widget -->
                           <div class="sidebar-widget post">
                               <div class="sidebar-title"><h3>Welcome, {{auth()->user()->name}}</h3></div>
                               <div class="widget-content">
                                    <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                                        <a class="nav-link @if(!request()->tab) active @else  @endif" id="v-pills-dash-tab" data-toggle="pill" data-target="#v-pills-dash" type="button" role="tab" aria-controls="v-pills-dash" @if(!request()->tab) aria-selected="true" @else aria-selected="false" @endif>Dashboard</a>
                                        <a class="nav-link @if(request()->tab == 'myorders') active @else  @endif" id="v-pills-orders-tab" data-toggle="pill" data-target="#v-pills-orders" type="button" role="tab" aria-controls="v-pills-orders"  @if(request()->tab == 'myorders') aria-selected="true" @else aria-selected="false" @endif  >My Orders</a>
                                        <a class="nav-link @if(request()->tab == 'wishlist') active @else  @endif" id="v-pills-wishlist-tab" data-toggle="pill" data-target="#v-pills-wishlist" type="button" role="tab" aria-controls="v-pills-wishlist" @if(request()->tab == 'wishlist') aria-selected="true" @else aria-selected="false" @endif >My Wishlist</a>
                                        <a class="nav-link @if(request()->tab == 'myaddress') active @else  @endif" id="v-pills-address-tab" data-toggle="pill" data-target="#v-pills-address" type="button" role="tab" aria-controls="v-pills-address" aria-selected="false" @if(request()->tab == 'myaddress') aria-selected="true" @else aria-selected="false" @endif >My Address</a>
                                        <a class="nav-link @if(request()->tab == 'myprofile') active @else  @endif" id="v-pills-profile-tab" data-toggle="pill" data-target="#v-pills-profile" type="button" role="tab" aria-controls="v-pills-profile" @if(request()->tab == 'myprofile') aria-selected="true" @else aria-selected="false" @endif >My Profile</a>
                                        <a class="nav-link" id="v-pills-password-tab" data-toggle="pill" data-target="#v-pills-password" type="button" role="tab" aria-controls="v-pills-password" aria-selected="false">Change Password</a>
                                        
                                        <a href="javascript:void(0);" data-toggle="modal" data-target="#modallgout" class="nav-link" style="color: black">Logout</a>
                                    </div>
                                   <!-- <ul class="nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                                       <li class="active" data-toggle="pill" data-target="#v-pills-dash" type="button" role="tab" aria-controls="v-pills-dash" aria-selected="true">
                                            Dashboard
                                        </li>
                                        <li class="" data-toggle="pill" data-target="#v-pills-orders" type="button" role="tab" aria-controls="v-pills-orders" aria-selected="false">
                                            My Orders
                                        </li>
                                        <li class="" data-toggle="pill" data-target="#v-pills-wishlist" type="button" role="tab" aria-controls="v-pills-wishlist" aria-selected="false">
                                            My Wishlist
                                        </li>
                                        <li class="" data-toggle="pill" data-target="#v-pills-profile" type="button" role="tab" aria-controls="v-pills-profile" aria-selected="false">
                                            My Profile
                                        </li>
                                        <li class="" data-toggle="pill" data-target="#v-pills-password" type="button" role="tab" aria-controls="v-pills-password" aria-selected="false">
                                            Change Password
                                        </li>
                                        <li class="">
                                            <a href="index.html">Logout</a>
                                        </li>
                                   </ul> -->
                               </div>
                            </div>
                       </aside>
                   </div>

                   
                    <div class="col-xl-8 col-sm-12">
                        <div class="inner-box">
                            <!-- Service Two -->
                            <section class="service-two products-grid-sec cart-product-list" style="background: #fff; padding: 0;">
                                <div class="auto-container">
                                    <div class="tab-content" id="v-pills-tabContent">
                                        <div class="tab-pane fade @if(request()->tab)  @else show active @endif " id="v-pills-dash" role="tabpanel" aria-labelledby="v-pills-dash-tab">
                                            <div class="sec-title mb-1"><h3>Dashboard</h3></div>
                                            <div class="order-list">
                                               <div class="row">
                                                        <div class="col-lg-12 col-sm-12">
                                                            <h5 class="mb-2">Current Order</h5>
                                                            @if(count($pending_orders))
                                                             @foreach($pending_orders as $row)
                                                            <div class="item">
                                                                @foreach($row->products as $p_row)
                                                                @endforeach
                                                                <div class="image">
                                                                    <img src="{{$p_row->images[0] ?? ''}}" alt="">
                                                                </div>
                                                                
                                                                <div class="lower-content">
                                                                    <h3><a href="#" style="pointer-events: none;">Order ID: <b>{{$row->ord_no}}</b></a></h3>
                                                                    <p style="font-size: 15px; margin-bottom: 3px;">Order Date and Time: {{$row->booking_date ? date('d F Y h:i A',strtotime(time_to_uae($row->booking_date))) :''}}</p>
                                                                    <span class="badge badge-pill badge-primary">{{$row->status_text}}</span>
                                                                    <div class="d-flex justify-content-between">
                                                                        <p class="price">{{config('global.default_currency_code')}} {{$row->grand_total}}</p>
                                                                        <div class="qty-wrap">
                                                                             @if($row->status != config('global.order_status_cancelled') && $row->status == config('global.order_status_pending'))
                                                                            <button class="del-btn mr-2 cancelorder" order-id="{{$row->order_id}}">Cancel</button>
                                                                            @endif
                                                                            <button class="del-btn vieworder" order-id="{{$row->order_id}}">View Details</button>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            @endforeach
                                                            @else


                                                            @endif
                                                        </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tab-pane fade order-list @if(request()->tab == 'myorders') show active @else  @endif" id="v-pills-orders" role="tabpanel" aria-labelledby="v-pills-orders-tab">
                                            <div class="sec-title mb-1"><h3>My Orders</h3></div>
                                            <div class="row">
                                                @if(count($my_orders) > 0)
                                                @foreach($my_orders as $row)
                                                <div class="col-lg-12 col-sm-12">
                                                    <div class="item">
                                                        @foreach($row->products as $p_row)
                                                        @endforeach
                                                        <div class="image">
                                                            <img src="{{$p_row->images[0] ?? ''}}" alt="">
                                                        </div>
                                                        
                                                        
                                                        <div class="lower-content">
                                                            <h3><a href="#" style="pointer-events: none;">Order ID: <b>{{$row->ord_no}}</b></a></h3>
                                                            <p style="font-size: 15px; margin-bottom: 3px;">Order Date and Time: {{$row->booking_date ? date('d F Y h:i A',strtotime(time_to_uae($row->booking_date))) :''}}</p>
                                                            <span class="badge badge-pill badge-primary">{{$row->status_text}}</span>
                                                            <div class="d-flex justify-content-between">
                                                                <p class="price">{{config('global.default_currency_code')}} {{$row->grand_total}}</p>
                                                                <div class="qty-wrap">
                                                                     @if($row->status != config('global.order_status_cancelled') && $row->status == config('global.order_status_pending'))
                                                                            <button class="del-btn mr-2 cancelorder" order-id="{{$row->order_id}}">Cancel</button>
                                                                            @endif
                                                                    <button class="del-btn vieworder" order-id="{{$row->order_id}}">View Details</button>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                @endforeach
                                                @else

                                                    <div class="myaccount-empty">
                                                        <img src="{{asset('web_assets/assets/images/no-orders-found.png')}}" class="img-fluid mx-auto" width="150">
                                                        <h4>No Orders Found</h4>
                                                    </div>
                                                @endif
                                               
                                               
                                            </div>
                                        </div>
                                        <div class="tab-pane fade @if(request()->tab == 'wishlist') show active @else  @endif" id="v-pills-wishlist" role="tabpanel" aria-labelledby="v-pills-wishlist-tab">
                                            <div class="sec-title mb-1"><h3>My Wishlist</h3></div>
                                            <div class="row wishlist-area">
                                                @if(count($my_wishlist))
                                                 @foreach($my_wishlist as $product)
                                                <div class="col-lg-6 col-sm-12 mb-2">
                                                    <div class="item mb-4">
                                                        <div class="image">
                                                           <a href="{{route('product_details',$product->slug)}}">
                                    @php
                                    $image = $product->inventory->image;
                                    @endphp
                                    @if(count($image))
                                    <img src="{{$image[0] ?? ''}}" alt="{{$product->product_name}}" />
                                    @endif
                                </a>
                                                        </div>
                                                        
                                                        <div class="lower-content">
                                                            <h3><a href="{{route('product_details',$product->slug)}}">{{$product->product_name}}</a></h3>
                                                            <div class="rate-inf"><div class="rateYoStat pl-0" data-rateyo-rating="3.5"></div>3.5</div> 
                                                            <div class="d-flex justify-content-between">
                                                                <p class="price">{{config('global.default_currency_code')}} {{$product->inventory->sale_price}}</p>
                                                                <a href="javascript:void(0);" class="add-wish added" onclick="addToFav({{$product->id}})"><i class="fas fa-heart"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                @endforeach
                                                @else

                                                    <div class="myaccount-empty">
                                                        <img src="{{asset('web_assets/assets/images/fav.png')}}" class="img-fluid mx-auto" width="150">
                                                        <h4>No Wishlist Found</h4>
                                                    </div>

                                                @endif
                                               
                                            
                                            </div>
                                        </div>
                                        <div class="tab-pane fade @if(request()->tab == 'myprofile') show active @else  @endif" id="v-pills-profile" role="tabpanel" aria-labelledby="v-pills-profile-tab">
                                            <div class="sec-title mb-1"><h3>My Profile</h3></div>
                                            
                                            <form class="custom-form" id="profile_form" method="POST">
                                                @csrf
                                            <input type="hidden" value="{{ route('user.my_profile_update') }}" id="send_url" name="send_url">
                                             <input type="hidden" value="{{$user->id}}" id="id" name="id">
                                                <div class="row clearfix">                                    
                                                    <div class="col-md-12 form-group">
                                                        <input type="text" name="first_name" id="name" placeholder="First Name*" value="{{$user->first_name}}" required="">
                                                    </div>

                                                    <div class="col-md-12 form-group">
                                                        <input type="text" name="last_name" id="address1" value="{{$user->last_name}}" placeholder="Last Name*" required="">
                                                    </div>

                                                    <div class="col-md-12 form-group">
                                                        <input type="text" id="address2" placeholder="Email Address" value="{{$user->email}}"  readonly>
                                                    </div>

                                                    <div class="col-md-4 form-group">
                                                        <select class="selectpicker" disabled>
                                                            <option>Select Dial code</option>
                                                            @if($countries->count() > 0) 
                            @foreach($countries as $country)
                            <option value="{{$country->dial_code}}" {{$user->dial_code == $country->dial_code ? 'selected' : ''}} >+{{$country->dial_code}} </option>
                            @endforeach 
                        @else 
                        @endif
                                                        </select>
                                                    </div>
                                                     <div class="col-md-8 form-group">
                                                        <input type="text" value="{{$user->phone}}" placeholder="Phone Number*"  required="" readonly>
                                                    </div>

                                                    <div class="col-md-12 form-group">
                                                        <input type="text" name="business_name" id="zipcode" placeholder="Zipcode" value="{{$user->business_name}}">
                                                    </div>
                                                    
                                                    
                                                    <!-- <div class="col-md-12 form-group">
                                                        <textarea name="" id="" rows="10" placeholder="Your Message..."></textarea>
                                                    </div> -->
                                                </div>
                                            <!--<button class="theme-btn btn-style-one checkout-btn secondery-btn mt-3"><span class="btn-title">Cancel</span></button>-->
                                            <button class="theme-btn btn-style-one checkout-btn mt-3"><span class="btn-title">Submit</span></button>
                                            <button class="theme-btn btn-style-one checkout-btn mt-3 changeph" type="button"><span class="btn-title">Change Phone Number</span></button>
                                            </form>


                                        
                                        </div>


                                        <div class="tab-pane fade" id="v-pills-password" role="tabpanel" aria-labelledby="v-pills-password-tab">
                                            <div class="sec-title mb-1"><h3>Change Password</h3></div>
                                            <form class="custom-form" id="reset-password-form" method="POST"  data-parsley-validate="true">
                                            @csrf
                                                <div class="row clearfix">                                    
                                                    <div class="col-md-12 form-group">
                                                        <input type="password" name="oldpassword"  placeholder="Old Password*" required="">
                                                    </div>

                                                    <div class="col-md-12 form-group">
                                                        <input type="password" name="password" id="password" placeholder="New Password*" required="">
                                                    </div>

                                                    <div class="col-md-12 form-group">
                                                        <input type="password" name="confaddress" data-parsley-equalto="#password"  data-parsley-equalto-message="Passwords must be same" placeholder="Confirm New Password" required>
                                                    </div>
                                                   <input type="hidden" value="{{route('user.change_user_password')}}" id="send_url" name="send_url" />
                                                </div>
                                            <!--<button class="theme-btn btn-style-one checkout-btn secondery-btn mt-3"><span class="btn-title">Cancel</span></button>-->
                                            <button class="theme-btn btn-style-one checkout-btn mt-3"><span class="btn-title">Submit</span></button>
                                            </form>
                                        </div>
                                        <div class="tab-pane fade @if(request()->tab == 'myaddress') show active @else  @endif" id="v-pills-address" role="tabpanel" aria-labelledby="v-pills-address-tab">
                                            <div class="mb-3" style="width: 100%; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 20px;">
                                                <div class="sec-title mb-0"><h3 class="mb-0">My Address</h3></div>
                                                <a href="javascript:void(0);" class="custom-modal-btn addressedit" address-id="0" style="font-size: 14px; color: #FFFFFF; background: #EC4760; padding: 10px 34px; display: flex; align-items: center; justify-content: center; gap: 5px">
                                                        <i class="fa-solid fa-plus"></i> Add Address
                                                </a>
                                            </div>
                                            <div class="row">
                                                @if(count($my_addresses))
                                                @foreach($my_addresses as $key => $address)
                                                <div class="col-lg-4 mb-3">
                                                    <div class="address-box position-relative h-100">
                                                        <div class="address-icon">
                                                            <i class="fa-solid fa-location-arrow user-address-icon"></i>
                                                        </div>
                                                        <div class="d-flex justify-content-between position-relative address-block-btn">
                                                          <label class="custom-selection options">
                                                              <input for="payOn" id="payOn" name="address" type="radio" value="1271" class="paymentOptionChoose" @if($address->is_default == 1) checked="checked" @endif>
                                                              <span class="checkmark"></span>
                                                          </label>
                                                      
                                                      </div>
                                                        <div class="address-box-info">
                                                            <!-- <h6>{{$address->address_type ?? ''}}</h6> -->
                                                            <p>{{$address->location ?? ''}}</p>
                                                        </div>
                                                        <div class="address-box-action">
                                                            <a href="javascript:void(0);" class="address-box-action-btn addressedit" address-id="{{$address->id}}" >
                                                                <i class="fa-solid fa-pen-to-square"></i>
                                                            </a>
                                                            <a href="javascript:void(0);" class="address-box-action-btn deleteaddress" address-id="{{$address->id}}">
                                                                <i class="fa-regular fa-trash-can"></i>
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                                @endforeach
                                                @else
                                                    <div class="myaccount-empty">
                                                        <img src="{{asset('web_assets/assets/images/no-address.png')}}" class="img-fluid mx-auto" width="150">
                                                        <h4>No Address Found</h4>
                                                    </div>

                                                @endif
                                               
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </section>
                            <!--End Service Two -->
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- End Sidebar Page Container -->

    
    @endsection
@section("script")

    <!--End Google Map APi-->
<script type="text/javascript">
    $('body').off('click', '.vieworder');
    $('body').on('click', '.vieworder', function(e) {
        var order_id = $(this).attr('order-id'); 
        
        $('#loder').show(); 
        $('#veiwDetailModal').modal('show'); 
         $.ajax({
           type: "POST",
           url: "{{route('user.order_details')}}",
           data: {'order_id': order_id,'_token':'{{ csrf_token() }}'},
           success: function (result) {
            $('#loder').hide();
            $('#accordionExample').html(result); 
            }
          });
    });

    $('body').off('click', '.cancelorder');
    $('body').on('click', '.cancelorder', function(e) {
        var order_id = $(this).attr('order-id'); 
        $('#submitcancel').attr('order-id',order_id); 
        $('#ordercancel').modal('show'); 
    });
    $('body').off('click', '#submitcancel');
    $('body').on('click', '#submitcancel', function(e) {
        $('#ordercancel').modal('hide');
        var order_id = $(this).attr('order-id'); 
        $.ajax({
           type: "POST",
           url: "{{route('user.cancel_order')}}",
           data: {'order_id': order_id,'_token':'{{ csrf_token() }}'},
           success: function (result) {
            $('#messagealert').html(result.message);
            $('#alertsuccess').modal('show');
            setTimeout(() => {
                    window.location.href = "{{route('user.my_account')}}?tab=myorders";
                }, 500);
            
            }
          });
        
    });



    $('body').off('click', '.addressedit');
    $('body').on('click', '.addressedit', function(e) {
        $('#addressform').html('');
        var address_id = $(this).attr('address-id');
        $.ajax({
           type: "POST",
           url: "{{route('user.edit_address')}}",
           data: {'address_id': address_id,'_token':'{{ csrf_token() }}'},
           success: function (result) {
             $('#addressform').html(result);
             $('#addressmodal').modal('show');
              initMap();
              initAutocomplete();
            }
          }); 
        //$('#submitcancel').attr('address_id',order_id); 
         
    });


    $('.change_address').on('click',function(e){
        
        e.preventDefault();  
        $('#address_id').val($('.addressid_opt:checked').val());
        $('#addressModal').modal('hide');
        
       
        $('#selected_address').html('<div class="lower-content">'+
                          '<h3><a href="#" style="pointer-events: none;">'+$('.addressid_opt:checked').attr('locname')+'</a></h3>'+
                          '<div class="d-flex justify-content-between">'+
                            '<p class="price">'+$('.addressid_opt:checked').attr('locaddress')+'</p>'+
                          '</div>'+
                        '</div>');
    });

    $('body').off('click', '.deleteaddress');
    $('body').on('click', '.deleteaddress', function(e) {
        var address_id = $(this).attr('address-id'); 
        $('#submitdelete').attr('address-id',address_id); 
        $('#addressdelete').modal('show'); 
    });

    $('body').off('click', '#submitdelete');
    $('body').on('click', '#submitdelete', function(e) {
        $('#ordercancel').modal('hide');
        var address_id = $(this).attr('address-id'); 
        $.ajax({
           type: "POST",
           url: "{{route('user.delete_address')}}",
           data: {'address_id': address_id,'_token':'{{ csrf_token() }}'},
           success: function (result) {
            $('#addressdelete').modal('hide'); 
            $('#messagealert').html(result.message);
            $('#alertsuccess').modal('show');
            setTimeout(() => {
                    window.location.href = "{{route('user.my_account')}}?tab=myaddress";
                }, 500);
            
            }
          });
        
    });
    $('body').off('click', '.changeph');
    $('body').on('click', '.changeph', function(e) {
      $("#changephonenumber").modal('show');
        });

     $('#changephoneform').on('submit',function(e){
        e.preventDefault();
       var formData = new FormData(this);
       var newdialcode = $('#newdialcode').val();
       var newphone = $('#newphone').val();
       $.ajax({
              type: "POST",                
              url: '{{route("user.change_mobile")}}',
              data: formData,
              contentType: false,
              processData: false,               
              dataType: 'json',
              success: function(res) {
                
                  if(res.status == 1) {
                     $('#changephonenumber').hide();
                     $('#dial_code').val(newdialcode);
                     $('#phone').val(newphone);
                     $('#otpModal').modal('show');
                     // $('#messagealert').html(res.message);
                     // $('#alertsuccess').modal('show');
                  }
                  else
                  {
                     $('#messagealert').html(res.message);
                     $('#alertsuccess').modal('show');
                  }
              }
          });
 
    });

     $('#otp-form-myaccount').on('submit',function(e){
        e.preventDefault();
       var formData = new FormData(this);

       $.ajax({
              type: "POST",                
              url: '{{route("user.change_mobile_update")}}',
              data: formData,
              contentType: false,
              processData: false,               
              dataType: 'json',
              success: function(res) {
                
                  if(res.status == 1) {
                     $('#otpModal').modal('hide');
                     $('#messagealert').html(res.message);
                     $('#alertsuccess').modal('show');
                     setTimeout(() => {
                    window.location.href = "{{route('user.my_account')}}?tab=myprofile";
                }, 500);
                  }
                  else
                  {
                     $('#otpModal').modal('hide');
                     $('#messagealert').html(res.message);
                     $('#alertsuccess').modal('show');
                  }
              }
          });
 
    });

    
    
    

    $('#state_id').on('change',function(){
        var state_id = $(this).val();
         $.ajax({
                type: "POST",                
                url: '{{url("common/cities/get_area_by_state")}}',
                data: {
                    'id' :state_id,
                    '_token' : '{{csrf_token()}}'
                },               
                dataType: 'json',
                success: function(res) {
                    $('#area_id').html(res.list);
                }
            });
    })

    var currentLat = 25.1170759;
    var currentLong = 55.2069705;
    //$("#location").val(currentLat+","+currentLong);

    currentlocation = {
        lat: currentLat,
        lng: currentLong,
    };
    var customPin = {
        url: "homepage/assets/images/map_pin.png",
        size: new google.maps.Size(50, 50),
        origin: new google.maps.Point(0, 0),
        anchor: new google.maps.Point(25, 50),
    };
    
    initAutocomplete();
    function initMap() {
        map2 = new google.maps.Map(document.getElementById("locationMap"), {
            center: {
                lat: currentlocation.lat,
                lng: currentlocation.lng,
            },
            zoom: 14,
            gestureHandling: "greedy",
            mapTypeControl: false,
            mapTypeControlOptions: {
                style: google.maps.MapTypeControlStyle.DROPDOWN_MENU,
            },
            streetViewControlOptions: {
                position: google.maps.ControlPosition.LEFT_BOTTOM,
            },
        });

        geocoder = new google.maps.Geocoder();

        // geocoder2 = new google.maps.Geocoder;
        usermarker = new google.maps.Marker({
            position: {
                lat: currentlocation.lat,
                lng: currentlocation.lng,
            },
            map: map2,
            draggable: true,
            icon: customPin,
            animation: google.maps.Animation.BOUNCE,
        });

        //map click
        google.maps.event.addListener(map2, "click", function (event) {
            updatepostition(event.latLng, "movemarker");
            //drag end event
            usermarker.addListener("dragend", function (event) {
                // alert();
                updatepostition(event.latLng, "movemarker");
            });
        });

        //drag end event
        usermarker.addListener("dragend", function (event) {
            // alert();
            updatepostition(event.latLng);
        });

        var input = document.getElementById('location');
            var searchBox = new google.maps.places.SearchBox(input);
            map2.controls[google.maps.ControlPosition.TOP_LEFT].push(input);

            // Bias the SearchBox results towards current map's viewport.
            map2.addListener('bounds_changed', function () {
                searchBox.setBounds(map2.getBounds());
            });

            var markers = [];
            // Listen for the event fired when the restaurant selects a prediction and retrieve
            // more details for that place.
            searchBox.addListener('places_changed', function () {
                var places = searchBox.getPlaces();

                if (places.length == 0) {
                    return;
                }

                // Clear out the old markers.
                markers.forEach(function (marker) {
                    marker.setMap(null);
                });
                markers = [];

                // For each place, get the icon, name and location.
                var bounds = new google.maps.LatLngBounds();
                places.forEach(function (place) {
                    if (!place.geometry) {
                        console.log("Returned place contains no geometry");
                        return;
                    }
                    var icon = {
                        url: place.icon,
                        size: new google.maps.Size(71, 71),
                        origin: new google.maps.Point(0, 0),
                        anchor: new google.maps.Point(17, 34),
                        scaledSize: new google.maps.Size(25, 25)
                    };

                    // Create a marker for each place.
                    markers.push(new google.maps.Marker({
                        map: map,
                        icon: icon,
                        title: place.name,
                        position: place.geometry.location
                    }));

                    if (place.geometry.viewport) {
                        // Only geocodes have viewport.
                        bounds.union(place.geometry.viewport);
                    } else {
                        bounds.extend(place.geometry.location);
                    }

                    //alert(place.geometry.location.lat());alert(place.geometry.location.lng());
                    document.getElementById('lat').value = place.geometry.location.lat(); //latitude
                    document.getElementById('long').value = place.geometry.location.lng(); //longitude

                });

                map2.fitBounds(bounds);
            });
    }
    function initAutocomplete() {
        // Create the search box and link it to the UI element.
        var input = document.getElementById("location");

        var autocomplete = new google.maps.places.Autocomplete(input);

        autocomplete.setComponentRestrictions({ country: ["ae"] });

        autocomplete.addListener("place_changed", function () {
            var place = autocomplete.getPlace();
            document.getElementById("location").innerHTML = place.formatted_address;
            document.getElementById("lat").innerHTML = place.geometry.location.lat();
            document.getElementById("long").innerHTML = place.geometry.location.lng();
            updatepostition(place.geometry.location);
        });


    }
    updatepostition = function (position, movemarker) {
        geocodePosition(position);
        usermarker.setPosition(position);
        map2.panTo(position);
        map2.setZoom(15);
        let createLatLong = position.lat() + "," + position.lng();
        $("#lat").val(position.lat());
        $("#long").val(position.lng());
        // console.log("Address Lat/long="+createLatLong);
        $("#location").val(createLatLong);
    };
    function geocodePosition(pos) {
        geocoder.geocode(
            {
                latLng: pos,
            },
            function (responses) {
                if (responses && responses.length > 0) {
                    usermarker.formatted_address = responses[0].formatted_address;
                } else {
                    usermarker.formatted_address = "Cannot determine address at this location.";
                }
                $("#location").val(usermarker.formatted_address);
            }
        );
    }

</script>





@endsection
       

