@extends('frontend.homepage_layouts.content')

@section('content')

<style>
    .spliduslider{
        overflow: hidden;
    }
    .site-wrapper footer{
        margin-top: 30px !important;
    }
    .splidunew-box::after{
        position: absolute;
        bottom: -2px;
        left: 0.25%;
        width: 99.5%;
        height: 100%;
        content: '';
        background: linear-gradient(250.94deg, #00AEFF 11.59%, #FF08C9 79.07%);
        border-radius: 10px;
        z-index: -3;
    }
    .spliduslider .swiper-slide{
        height: auto !important; 
    }
</style>
    <link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/body-white.css"/>
    <!-- Slider Starts Here-->
    <section class="custom-slider">
        <div class="container">
            @if(isset($data['sliders']) && count($data['sliders']) > 0)
                <div class="home-slide-cover mt-30 position-relative">
                    <div class="hero-slider-1 style-4 dot-style-1 dot-style-1-position-1">
                        @foreach($data['sliders'] as $key=>$slider_row)
                            <?php
                            $redirect_url = '#';
                            if ($slider_row->type == 'take_me_to_the_event') {
                                $redirect_url = route('experience', $slider_row->event_id);
                            }
                            if ($slider_row->type == 'take_me_to_the_chef') {
                                $redirect_url = route('underground_dining_chef', $slider_row->udchef_id);
                            }
                            if ($slider_row->type == 'open_an_external_link') {
                                $redirect_url = $slider_row->link;
                            }
                            ?>
                            <a href="{{$redirect_url}}" @if($slider_row->type == 'open_an_external_link') target="_blank" @endif>
                                <div class="single-hero-slider single-animation-wrap"
                                     style="background-image: url({{$data['base_url'].$slider_row->image}});">
                                    <div class="slider-content">
                                        <h1 class="display-2 mb-40">
                                            {{$slider_row->title}}
                                        </h1>
                                        <p class="mb-65">
                                            {{$slider_row->description}}
                                        </p>
                                    </div>
                                </div>
                            </a>
                        @endforeach
                    </div>
                    <!-- <div class="swiper-button-next"></div>
                    <div class="swiper-button-prev"></div> -->
                </div>
            @endif
        </div>
    </section>
    <!-- Slider Ends Here-->

    <!-- Categories Starts Here -->
    @if(isset($data['categories']) && count($data['categories']) > 0)
        <section class="pt-2 pt-lg-0 mt-2 mb-2">
            <div class="container">
                <!-- <div class="row justify-content-center">
                    <div class="col-12">
                        <h2 class="section-title">Explore Categories</h2>
                    </div>
                </div> -->
                <!-- Additional required wrapper -->
                        <div class="categories-slider">
                            <!-- Slides -->
                            @foreach($data['categories'] as $c_key=>$category_row)
                                @if($category_row->title)
                                @endif
                                <div class="single-category-product h-100">
                                    <div class="card-2 h-100">
                                        <figure class="img-hover-scale overflow-hidden">
                                            <a href="{{$category_row->coming_soon == 1 ? 'javascript:void(0);': route('underground_dining')}}"><img
                                                    src="{{$data['base_url'].$category_row->image}}" alt=""/></a>
                                        </figure>
                                        @if($category_row->coming_soon == 1)
                                            <!-- <h6><a href="javascript:void(0);">Coming Soon</a></h6> -->
                                        @else
                                            <h6><a href="{{route('underground_dining')}}">{{ $category_row->title}}</a>
                                            </h6>
                                        @endif
                                    </div>
                                </div>
                            @endforeach
                            <!-- <div class="single-category-product h-100">
                            <div class="card-2 coming-soon">
                                <figure class="img-hover-scale overflow-hidden">
                                    <a href="javascript:void(0);"><img src="{{asset('homepage/web_assets')}}/image/categories/soon-3.svg" alt="" /></a>
                                </figure>
                                <h6><a href="javascript:void(0);">Coming Soon</a></h6>
                            </div>
                        </div> -->
                        </div>
            </div>
        </section>
    @endif
    <!-- Categories Ends Here -->

    <!-- Recommended For You Starts Here -->
    @if(isset($data['section']) && count($data['section']) > 0)
        @foreach($data['section'] as $s_key=>$section_row)
            @if(($section_row['type'] == 1) || ($section_row['type'] == 2 ))
                <section class="pt-4 recommended-for-you">
                    <div class="container">
                        <div class="row align-items-center">
                            <div class="col-6 mb-4">
                                <h3 class="section-title mb--0 text-uppercase">{{$section_row['title']}}</h3>
                            </div>
                            <div class="col-6 mt_mobile--15 mb-4">
                                <div class="view-more-btn text-end">
                                    <a class="btn-transparent view-all-btn"
                                       href="{{route('section',$section_row['id'])}}"
                                    >View All</a>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="spliduslider pb-2">
                                <div class="swiper-wrapper pb-2">
                                    @if($section_row['type'] == 1)
                                        @foreach($section_row['items'] as $i_key=>$item_row)
                                            @if($i_key < 3)
                                            
                                                    <div class="swiper-slide mb-4">
                                                        <!-- <div class="image-text-overlay text-bottom-left"
                                                            style="background-image: url({{$data['base_url'].$item_row->chef->chef_masterimage}});">
                                                            <div class="overlay-content">
                                                                <a href="{{route('underground_dining_chef',$item_row->chef_id)}}"
                                                                class="overlay-link">
                                                                    <div class="overlay-content-inner">
                                                                        <div class="overlay-content-left">
                                                                            <a href="{{route('underground_dining_chef',$item_row->chef_id)}}"
                                                                            class="overlay-title">
                                                                                {{$item_row->chef->brand_name}}
                                                                            </a>
                                                                            @if($item_row->chef->review_count >= 5)
                                                                                <span class="rating-box"><i class="fa-solid fa-star"></i> {{number_format($item_row->chef->review,1)}}</span>
                                                                            @endif
                                                                            <br/>
                                                                            <a href="{{route('underground_dining_chef',$item_row->chef_id)}}"
                                                                            class="overlay-subtext">
                                                                                @foreach($item_row->chef->cuisines as $c_key => $cuisine)
                                                                                    @if($c_key == 0)
                                                                                        {{$cuisine->title}}
                                                                                    @else
                                                                                        , {{$cuisine->title}}
                                                                                    @endif
                                                                                @endforeach
                                                                            </a>
                                                                        </div>
                                                                        <div class="overlay-content-right">
                                                                    <span class="filled"
                                                                        onclick="addToFav('chef',{{$item_row->chef_id}})">
                                                                        <i class="chef-fav-{{$item_row->chef_id}}  @if($item_row->chef->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white  @endif  animate__animated"
                                                                        ></i>
                                                                    </span>
                                                                        </div>
                                                                    </div>
                                                                </a>
                                                            </div>
                                                            <div class="overlay-white"></div>
                                                        </div> -->

                                                        <div class="splidunew-box h-100 position-relative bg-white">
                                                            <div class="splidunew-box-img">
                                                                <img src="{{$data['base_url'].$item_row->chef->chef_masterimage}}" class="img-fluid" alt="">
                                                            </div>
                                                            <div class="splidunew-box-content align-items-start bg-white">
                                                                <div class="content-left">
                                                                    <h4 class="experience-title">
                                                                        {{$item_row->chef->brand_name}}
                                                                        @if($item_row->chef->review_count >= 5)
                                                                                <div class="rating-box"><i class="fa-solid fa-star"></i> {{number_format($item_row->chef->review,1)}}</div>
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
                                                                    <p class="splidunew-box-cusines text-black mt-2">{{(implode(', ', $cusins)) ?? ''}}</p>
                                                                </div>
                                                                <div class="content-right">
                                                                    <a href="javascript:Void();"  onclick="loadShareModal({{$item_row->chef_id}},'chef')">
                                                                        <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg"
                                                                            width="20" alt=""/>
                                                                    </a>
                                                                    <span class="filled"
                                                                        onclick="addToFav('chef',{{$item_row->chef_id}})">
                                                                        <i class="text-black chef-fav-{{$item_row->chef_id}}  @if($item_row->chef->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white  @endif  animate__animated"
                                                                        ></i>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                            <a href="{{route('underground_dining_chef',$item_row->chef_id)}}" class="overlay-newlink"></a>
                                                        </div>
                                                    </div>
                                                
                                            @endif
                                        @endforeach
                                    @endif
                                    @if($section_row['type'] == 2)
                                        @foreach($section_row['items'] as $i_key=>$item_row)
                                            @if(isset($item_row->dinein->title) &&  $i_key < 3)
                                                {{--<div class="swiper-slide mb-4">
                                                    <div class="image-text-overlay text-bottom-left"
                                                        style="background-image: url({{$data['base_url'].$item_row->dinein->app_banner_attachment}});">
                                                        <div class="overlay-content">
                                                            <a href="{{route('experience',$item_row->dining_id)}}"
                                                            class="overlay-link">
                                                                <div class="overlay-content-inner">
                                                                    <div class="overlay-content-left">
                                                                        <a href="{{route('experience',$item_row->dining_id)}}"
                                                                        class="overlay-title">
                                                                            {{$item_row->dinein->title}}
                                                                        </a><br/>
                                                                            @php
                                                                                $cusins = [];
                                                                            @endphp
                                                                            @foreach($item_row->dinein->cuisines as $c_key => $cuisine)
                                                                                @php
                                                                                    $cusins[] = $cuisine->title;
                                                                                @endphp
                                                                            @endforeach
                                                                        <a href="{{route('experience',$item_row->dining_id)}}"
                                                                        class="overlay-subtext">{{(implode(', ', $cusins)) ?? ''}}</a>
                                                                    </div>
                                                                    <div class="overlay-content-right">
                                                                    <span class="filled" onclick="addToFav('dining',{{$item_row->dining_id}})">
                                                                        <i class="dining-fav-{{$item_row->dining_id}}  
                                                                            @if($item_row->dinein->is_fav) 
                                                                                fa-solid fa-heart text-white 
                                                                            @else 
                                                                                far fa-heart text-white  
                                                                            @endif 
                                                                            animate__animated"></i>
                                                                    </span>
                                                                    </div>
                                                                </div>
                                                            </a>
                                                        </div>
                                                        <div class="overlay-white"></div>
                                                    </div>
                                                </div>--}}

                                                <!-- /////////////////////// -->
                                                <div class="swiper-slide mb-4">
                                                    <div class="splidunew-box h-100 position-relative bg-white">
                                                        <div class="splidunew-box-img">
                                                            <img src="{{$data['base_url'].$item_row->dinein->app_banner_attachment}}" class="img-fluid" alt="">
                                                        </div>
                                                        <div class="splidunew-box-content align-items-start bg-white">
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
                                                                <p class="splidunew-box-cusines text-black mt-2">{{(implode(', ', $cusins)) ?? ''}}</p>
                                                            </div>
                                                            <div class="content-right">
                                                                <a href="javascript:Void();"  onclick="loadShareModal({{$item_row->dining_id}},'dining')">
                                                                    <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg" width="20" alt="" />
                                                                </a>
                                                                <span class="filled"
                                                                    onclick="addToFav('dining',{{$item_row->dining_id}})">
                                                                    <i class="text-black dinein-fav-{{$item_row->dining_id}}  @if($item_row->dinein->is_fav) fa-solid fa-heart text-white @else far fa-heart text-white  @endif  animate__animated"
                                                                    ></i>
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
                        </div>
                    </div>
                </section>
            @endif
        @endforeach
    @endif
    <!-- Share Modal -->
        <div class="share-modal-wrapper modal fade" id="shareModal" tabindex="-1" aria-hidden="true">
            <!-- <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i
                    class="fa-solid fa-xmark"></i>
            </button> -->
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

    <script>
         $(window).on('load', function () {
            @if(session('message'))
                    Swal.fire(
                        'Alert!',
                        '{{ session('message') }}',
                        'Worning'
                    );
            @endif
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

       
    </script>
   
@endsection
