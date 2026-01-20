@extends('frontend.homepage_layouts.content')

@section('metaTags')
    <meta property="og:title" content="{{"Experience: ".$dining->title}}">
    <meta property="og:description" content="{{ $dining->experience_summary }}">
    <meta property="og:image" content="{{$data['base_url'].$dining->chef->chef_masterimage ?? '#'}}">
    <meta property="og:url" content="{{route('experience', $dining->id)}}">
    <meta name="twitter:card" content="{{$data['base_url'].$dining->chef->chef_masterimage ?? '#'}}">
@endsection
@section('content')

    <style>
        .slider-nav-thumbnails .slick-track {
            margin: inherit;
        }
        .cusine-name-box-right .price-tag{
            width: 120px;
            margin-left: auto;
        }
    </style>

    <!-- Custom Breadcrumb Starts here -->

    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading text-capitalize">{{$dining->title}}</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <!-- <li class="item"><a href="{{route('home_page')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li> -->
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item"><a href="{{route('underground_dining')}}">Underground Dining</a></li>
                            @if(isset($dining->chef->brand_name))
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item"><a href="{{route('underground_dining_chef',$dining->chef->id)}}" class="text-capitalize">{{$dining->chef->brand_name  }}</a></li>
                            @endif
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item current page_heading text-capitalize">{{$dining->title}}</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->

    <section class="pt-3 pt-lg-5 pb-5">
        <div class="container">
            <div class="row justify-content-around">
                <div class="col-lg-6 col-sm-12 col-xs-12 mb-md-5 detail_gallery_wrapper">
                    <div class="detail-gallery theiaStickySidebar">
                        <div class="product-image-slider">
                            <figure class="border-radius-10" data-fancybox
                                    data-src="{{$data['base_url'].$dining->app_banner_attachment}}">
                                <img src="{{$data['base_url'].$dining->app_banner_attachment}}" class="img-fluid"
                                     alt="experience image"/>
                            </figure>
                            @foreach($dining->gallery as $g_key => $gallery)
                                @if(!$gallery->master_status)
                                    <figure class="border-radius-10" data-fancybox
                                            data-src="{{$data['base_url'].$gallery->image}}">
                                        <img src="{{$data['base_url'].$gallery->image}}" class="img-fluid"
                                             alt="experience image"/>
                                    </figure>
                                @endif
                            @endforeach
                        </div>
                        <!-- THUMBNAILS -->
                        <div class="slider-nav-thumbnails">
                            <div><img src="{{$data['base_url'].$dining->app_banner_attachment}}" class="img-fluid"
                                          alt="experience image"/></div>
                            @foreach($dining->gallery as $g_key => $gallery)
                                @if(!$gallery->master_status)
                                <div><img src="{{$data['base_url'].$gallery->image}}" class="img-fluid"
                                          alt="experience image"/></div>
                                @endif
                            @endforeach
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-sm-12 col-xs-12">
                    <div class="row align-items-center">
                        <div class="col-lg-8 col-md-9 col-7">
                            <div class="cusine-name-box-left">
{{--                                @if(isset($dining->chef->chef_masterimage))--}}
{{--                                    <img src="{{$data['base_url'].$dining->chef->chef_masterimage}}" class="img-fluid"--}}
{{--                                         alt="">--}}
{{--                                @endif--}}
                                <div>
                                    <h4 class="text-capitalize">{{$dining->title}}</h4>
                                    <p>{{$dining->location ?? ''}}</p>
                                </div>
                            </div>
                        </div>
                        <td></td>
                        <div class="col-lg-4 col-md-3 col-5">
                            <div class="cusine-name-box-right">
                                <div class="price-tag">
                                    @if($dining->discount_price && $dining->discount_price < $dining->price_person)
                                        <h6 class="old-price mb-0">{{config('global.default_currency_code')}} {{$dining->price_person}}</h6>
                                    @endif
                                    <h3 class="new-price mb-1">{{config('global.default_currency_code')}}
                                        <strong> {{ $dining->discount_price && $dining->discount_price < $dining->price_person ? ($dining->discount_price) : $dining->price_person }}</strong>
                                    </h3>
                                    <p class="mb-0 text-white">per person</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 mt-2 mt-lg-4">
                            <div class="cusine-tags">
                                <h3 class="section-title mb--0 text-white">Cuisine</h3>
                                <ul>
                                    @foreach($dining->cuisines as $c_key => $cuisine)
                                        <li>{{$cuisine['title']}}</li>
                                    @endforeach
                                </ul>
                            </div>
                        </div>
                        <div class="col-12 mt-2">
                            <div class="cusine-summary">
                                <h3 class="section-title mb-2 text-white">Experience Summary</h3>
                                <!-- <p>{!! $dining->experience_summary !!}</p> -->
                                <pre>{!! $dining->experience_summary !!}</pre>
                            </div>
                        </div>
                        <div class="col-12 mt-2">
                            <div class="allergen-tags">
                                <h3 class="section-title mb-2 text-white">Allergens</h3>
                                <ul>
                                    @foreach($dining->allergens as $a_key => $allergen)
                                        <li>{{$allergen->title}}</li>
                                    @endforeach
                                </ul>
                            </div>
                        </div>
                        <div class="col-12 mt-2">
                            <div class="menu-details">
                                <h3 class="section-title mb-2 text-white">Menu Details</h3>
                                <pre>{!! $dining->menu_description !!}</pre>
                            </div>
                        </div>
                        

                         @if ($dining->menu_attachment)
                         <div class="col-12 mt-4">
                            <a href="#!" data-fancybox data-src="{{$dining->MENU_ATTACHMENT_FILE()}}" class="btn-custom">Menu</a>
                        </div>
                        @endif
                        
                        <div class="col-12 mt-4">
                            <div class="guidelines-details">
                                <h3 class="section-title mb-3 text-white">Guidelines</h3>
                                <pre>{!! $dining->guidelines_information !!}</pre>
                            </div>
                        </div>
                        {{--
                        <div class="col-12 mt-4">
                            <h3 class="section-title mb-3 text-white">Logistics info</h3>
                            <p class="text-white">
                                {!! $dining->logistic_information ? $dining->logistic_information : 'Location will be shown '.$dining->enable_location_timing.' hours before the experience.' !!}

                                @php
                                    $loca = $dining->event_location_link ?? '';
                                        $loca = "https://www.google.co.in/maps/dir/?saddr=&daddr=".$dining->location_latitude.",".$dining->location_longitude."&directionsmode=driving" ??'';
                                    if($dining->location_map_status){

                                    }
                                @endphp
                                @if($dining->location_map_status)
                                @else
                                @endif
                                <br>
                                <a href="{{$loca}}" target="_blank" class="event-details-btn1 br-tr-bl">{{$dining->event_location_link}}</a>

                            </p>
                        </div>
                        --}}

                        <div class="col-12 mt-2 mb-4">
                            <h3 class="section-title mb-3 text-white">Cancellation Policy</h3>

                            @foreach($dining->cancels as $ca_key => $cancel)
                                                    <p class="text-white">{{$ca_key +1}}. Cancel Before {{$cancel->hours}} hours : <span
                                                            class="pink-color">Get {{$cancel->refund}}% Refund</span>
                                                    </p>
                                                @endforeach
                        </div>

                        <div class="col-12 mt-2 mb-4 d-none">
                            <div class="booking-info-accordon">
                                <div class="accordion" id="accordionExample">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingOne">
                                            <button class="accordion-button" type="button" data-bs-toggle="collapse"
                                                    data-bs-target="#collapseOne" aria-expanded="true"
                                                    aria-controls="collapseOne">
                                                guidelines
                                            </button>
                                        </h2>
                                        <div id="collapseOne" class="accordion-collapse collapse show"
                                             aria-labelledby="headingOne" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                <p class="mb-0">
                                                    {!! $dining->guidelines_information !!}
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingThree">
                                            <button class="accordion-button collapsed" type="button"
                                                    data-bs-toggle="collapse" data-bs-target="#collapseThree"
                                                    aria-expanded="false" aria-controls="collapseThree">
                                                cancellation policy
                                            </button>
                                        </h2>
                                        <div id="collapseThree" class="accordion-collapse collapse"
                                             aria-labelledby="headingThree" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                @foreach($dining->cancels as $ca_key => $cancel)
                                                    <p>{{$ca_key +1}} . Cancel Before {{$cancel->hours}} hours : <span
                                                            class="pink-color">Get {{$cancel->refund}}% Refund</span>
                                                    </p>
                                                @endforeach
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 pt-3 pb-3 text-center text-lg-start">
                            @if($deep_link)
                                <button class="btn-custom" type="button" data-bs-toggle="modal"
                                        data-bs-target="#reject_invitation_model" style="margin-right:10px;">Reject
                                </button>
                                <button class="btn-custom" type="submit" form="deep_link-form">Accept</button>

                            @else
                                @php
                                    $month = $data['months'][0] ?? '';
                                @endphp
                                <a href="{{route('user.checkout',['id'=>$dining->id,'month'=>$month])}}"
                                   class="btn-custom book-now-btn text-white">Book Now</a>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <form method="POST" class="form-deep_link deep_link-form" id="deep_link-form">
        @csrf
        <input type="hidden" value="{{ route('user.invitation_accept') }}" id="send_url">
        <input type="hidden" value="{{ $deep_link }}" id="deep_link" name="link">
        <input type="hidden" value="{{ $confirm_number }}" id="confirm_number" name="confirm_number">
        <input type="hidden" value="1" id="invitation_type" name="type">
    </form>
    <form method="POST" class="form-deep_link deep_link" id="deep_link_reject">
        @csrf
        <input type="hidden" value="{{ route('user.invitation_accept') }}" id="send_url_reject">
        <input type="hidden" value="{{ $deep_link }}" id="deep_link" name="link">
        <input type="hidden" value="{{ $confirm_number }}" id="confirm_number" name="confirm_number">
        <input type="hidden" value="0" id="invitation_type" name="type">
    </form>

    <div class="modal fade" id="reject_invitation_model" tabindex="-1" aria-labelledby="exampleModalLabel"
         aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-body text-center pb-0">
                    <img src="{{asset('homepage/web_assets')}}/image/logo/logo.svg" class="img-fluid mb-4" width="120"
                         alt="">
                    <h2 class="pink-color mb-2"><strong>Are you sure to reject the invitation?</strong></h2>
                    <div class="col-12 pt-3 pb-3">
                        <button class="btn-custom" data-bs-dismiss="modal" aria-label="Close">Cancel</button>
                        <button class="btn-custom" type="submit" form="deep_link_reject">Confirm</button>
                    </div>

                    <!-- <a href="{{route('user.my-wallet')}}" class="btn-custom invite-guest-btn">Go to wallet</a> -->
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="accept-success" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-body text-center pb-0">
                    <img src="{{asset('homepage/web_assets')}}/image/logo/logo.svg" class="img-fluid mb-4" width="120"
                         alt="">
                    <h2 class="pink-color mb-2"><strong id="accept_invitation_message"></strong></h2>
                    <a href="{{route('user.orders')}}" class="btn-custom invite-guest-btn accept_invitation_route">See
                        you orders</a>
                </div>
            </div>
        </div>
    </div>

@endsection
@section("script")

    <script>
        $(document).ready(function () {
            $('.detail_gallery_wrapper')
                .theiaStickySidebar({
                    additionalMarginTop: 120
                });
        });

        $(window).on('load', function () {
            @if(session('message'))
                    Swal.fire(
                        'Alert!',
                        '{{ session('message') }}',
                        'Worning'
                    );
            @endif
        });

    </script>

@endsection
