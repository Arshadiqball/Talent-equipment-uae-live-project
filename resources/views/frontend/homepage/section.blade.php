@extends('frontend.homepage_layouts.content')

@section('content')

<!-- <link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/body-white.css" /> -->
    <!-- Custom Breadcrumb Starts here -->

    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading">{{$data['section']['title'] ?? ''}}</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <!-- <li class="item"><a href="{{route('reservations')}}">Reservation</a></li> -->
                            <!-- <li class="separator"><i class="fa-solid fa-angle-right"></i></li> -->
                            <li class="item current page_heading">{{$data['section']['title'] ?? ''}}</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>
<!-- Recommended For You Starts Here -->
@if(isset($data['section']) && count($data['section']) > 0)
    @if(($data['section']['type'] == 1) || ($data['section']['type'] == 2 ))
        <section class="pt-4 pb-4 mt-4 recommended-for-you">
            <div class="container">
                <div class="row align-items-center d-none">
                    <div class="col-lg-6 col-md-6 col-sm-6 col-12 mb-4">
                        <!-- <h3 class="section-title mb--0 text-lowercase">{{$data['section']['title']}}</h3> -->
                    </div>
                    <div class="col-lg-6 col-md-6 col-sm-6 col-12 mt_mobile--15 mb-4">
                        <div class="view-more-btn text-start text-sm-end">
                            <!-- <a class="btn-transparent view-all-btn"
                            href="{{ $data['section']['type'] == 1 ? route('underground_dining_chefs') :  route('underground_dining') }}"
                            >VIEW ALL</a> -->
                        </div>
                    </div>
                </div>

                <div class="row">
                    @if($data['section']['type'] == 1)
                        @foreach($data['section']['items'] as $i_key=>$item_row)
                            <div class="col-lg-4 col-md-6 col-12 mb-4">
                                <!-- <div class="image-text-overlay text-bottom-left" style="background-image: url({{$data['base_url'].$item_row->chef->chef_masterimage}});">
                                    <div class="overlay-content">
                                        <a href="{{route('underground_dining_chef',$item_row->chef_id)}}" class="overlay-link">
                                            <div class="overlay-content-inner">
                                                <div class="overlay-content-left">
                                                    <a href="{{route('underground_dining_chef',$item_row->chef_id)}}" class="overlay-title">
                                                        {{$item_row->chef->brand_name}}
                                                    </a>
                                                    @if($item_row->chef->review_count >= 5)
                                                        <span class="rating-box"><i class="fa-solid fa-star"></i> {{number_format($item_row->chef->review,1)}}</span>
                                                    @endif
                                                    <br />
                                                    <a href="{{route('underground_dining_chef',$item_row->chef_id)}}" class="overlay-subtext">
                                                        @foreach($item_row->chef->cuisines as $c_key => $cuisine)
                                                            {{$cuisine->title}},
                                                        @endforeach
                                                    </a>
                                                </div>
                                                <div class="overlay-content-right">
                                                    <span class="filled"
                                                          onclick="addToFav('chef',{{$item_row->chef_id}})">
                                                            <i class="chef-fav-{{$item_row->chef_id}}  @if($item_row->chef->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white @endif animate__animated"
                                                               ></i>
                                                        </span>
                                                </div>
                                            </div>
                                        </a>
                                    </div>
                                    <div class="overlay-white"></div>
                                </div> -->
                                <div class="splidunew-box h-100 position-relative bgdark-splidu">
                                    <div class="splidunew-box-img">
                                        <img src="{{$data['base_url'].$item_row->chef->chef_masterimage}}" class="img-fluid" alt="" />
                                    </div>
                                    <div class="splidunew-box-content bgdark-splidu mt-1 mb-1">
                                        <div class="content-left">
                                            <h4 class="experience-title">
                                                {{$item_row->chef->brand_name}}
                                                @if($item_row->chef->review_count >= 5)
                                                        <span class="rating-box"><i class="fa-solid fa-star"></i> {{number_format($item_row->chef->review,1)}}</span>
                                                    @endif
                                            </h4>

                                            @php
                                                $cusins = [];
                                            @endphp
                                            @foreach($item_row->chef->cuisines as $c_key => $cuisine)
                                                @php
                                                    $cusins[] = $cuisine->title;
                                                @endphp
                                            @endforeach


                                            <p class="splidunew-box-cusines mt-2">
                                                {{(implode(', ', $cusins)) ?? ''}}
                                            </p>
                                        </div>
                                        <div class="content-right">
                                            <span class="filled" onclick="addToFav('chef',{{$item_row->chef_id}})">
                                                <i class="chef-fav-{{$item_row->chef_id}}  @if($item_row->chef->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white @endif animate__animated"></i>
                                            </span>
                                        </div>
                                    </div>
                                    <a href="{{route('underground_dining_chef',$item_row->chef_id)}}" class="overlay-newlink"></a>
                                </div>
                            </div>
                        @endforeach
                    @endif
                    @if($data['section']['type'] == 2)
                        @foreach($data['section']['items'] as $i_key=>$item_row)
                            @if(isset($item_row->dinein->title))
                                <div class="col-lg-4 col-md-6 col-12 mb-4">
                                    <!-- <div class="image-text-overlay text-bottom-left" style="background-image: url({{$data['base_url'].$item_row->dinein->app_banner_attachment}});">
                                        <div class="overlay-content">
                                            <a href="{{route('experience',$item_row->dining_id)}}" class="overlay-link">
                                                <div class="overlay-content-inner">
                                                    <div class="overlay-content-left">
                                                        <a href="{{route('experience',$item_row->dining_id)}}" class="overlay-title">
                                                            {{$item_row->dinein->title}}
                                                        </a><br />
                                                        <a href="{{route('experience',$item_row->dining_id)}}" class="overlay-subtext">
                                                            @foreach($item_row->dinein->cuisines as $c_key => $cuisine)
                                                                {{$cuisine->title}},
                                                            @endforeach
                                                        </a>
                                                    </div>
                                                    <div class="overlay-content-right">
                                                       <span class="filled"
                                                             onclick="addToFav('dining',{{$item_row->dining_id}})">
                                                            <i class="dining-fav-{{$item_row->dining_id}}  @if($item_row->dinein->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white @endif animate__animated"
                                                               id=""></i>
                                                        </span>
                                                    </div>
                                                </div>
                                            </a>
                                        </div>
                                        <div class="overlay-white"></div>
                                    </div> -->
                                    <div class="splidunew-box h-100 position-relative bgdark-splidu">
                                        <div class="splidunew-box-img">
                                            <img src="{{$data['base_url'].$item_row->dinein->app_banner_attachment}}" class="img-fluid" alt="" />
                                        </div>
                                        <div class="splidunew-box-content bgdark-splidu mt-1 mb-1">
                                            <div class="content-left">
                                                <h4 class="experience-title">
                                                    {{$item_row->dinein->title}}
                                                </h4>
                                                @php
                                                    $cusins = [];
                                                @endphp
                                                @foreach($item_row->dinein->cuisines as $c_key => $cuisine)
                                                    @php
                                                        $cusins[] = $cuisine->title;
                                                    @endphp
                                                @endforeach
                                                <p class="splidunew-box-cusines mt-1">
                                                    {{(implode(', ', $cusins)) ?? ''}}
                                                </p>
                                            </div>
                                            <div class="content-right">
                                                <span class="filled" onclick="addToFav('dining',{{$item_row->dining_id}})">
                                                    <i class="dining-fav-{{$item_row->dining_id}}  @if($item_row->dinein->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white @endif animate__animated" id=""></i>
                                                </span>
                                            </div>
                                        </div>
                                        <a href="{{route('experience',$item_row->dining_id)}}" class="overlay-newlink"></a>
                                    </div>

                                </div>
                            @endif
                        @endforeach
                    @endif
                </div>
            </div>
        </section>
    @endif
@endif

@endsection
