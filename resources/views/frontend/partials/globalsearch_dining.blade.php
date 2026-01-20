<div class="col-xl-4 col-lg-6 col-md-6 mb-4 position-relative ">
    <!-- <div class="image-text-overlay text-bottom-left"
         style="background-image: url({{config('app.CDN_URL').$row->image}});">
        <div class="overlay-content">
            <a href="{{route('experience',$row->id)}}" class="overlay-link">
                <div class="overlay-content-inner">
                    <div class="overlay-content-left">
                        <a href="{{route('experience',$row->id)}}" class="overlay-title">{{$row->name ?? ($row->title ?? '')}}</a>
                        {{--                                                    @if($row->review > 0)--}}
                        {{--                                                        <span class="rating-box"><i class="fa-solid fa-star"></i> {{number_format($row->review,1)}}</span>--}}
                        {{--                                                    @endif--}}
                        <br/>
                        <a href="{{route('experience',$row->id)}}" class="overlay-subtext">
                            @foreach($row->cuisines as $c_key => $cuisine)
                                @if($c_key == 0)
                                    {{$cuisine->title ?? ($cuisine['title'] ?? '')}}
                                @else
                                    , {{$cuisine->title ?? ($cuisine['title'] ?? '')}}
                                @endif
                            @endforeach
                        </a>
                    </div>
                    <div class="overlay-content-right">
                        <a href="javascript:Void();"
                           onclick="loadShareModal({{$row->id}},'dining')">
                            <img
                                src="{{asset('homepage/web_assets')}}/image/icon/share.svg"
                                width="25" alt=""/>
                        </a>
                        <span class="filled"
                              onclick="addToFav('dining',{{$row->id}})">
                                <i class="dining-fav-{{$row->id}}  @if($row->is_fav == 1) fa-solid fa-heart text-white @else far fa-heart text-white @endif  animate__animated"
                                ></i>
                            </span>
                    </div>
                </div>
                <div class="price-tag price-tag-search">
                    @if($row->discount_price && $row->discount_price < $row->price_person)
                        <h6 class="old-price mb-0">{{config('global.default_currency_code')}} {{$row->price_person}}</h6>
                    @endif
                    <h3 class="new-price mb-1">{{config('global.default_currency_code')}}
                        <strong> {{ $row->discount_price && $row->discount_price < $row->price_person ? ($row->discount_price) : $row->price_person }}</strong>
                    </h3>
                    <p class="mb-0 text-white">per person</p>
                </div>
            </a>
        </div>
        <div class="overlay-white"></div>
    </div> -->


    <div class="splidunew-box h-100 position-relative bgdark-splidu">
        <div class="price-tag price-tag-search" style="top:-6.5px;">
            @if($row->discount_price && $row->discount_price < $row->price_person)
                <h6 class="old-price mb-0">{{config('global.default_currency_code')}} {{$row->price_person}}</h6>
            @endif
            <h3 class="new-price mb-1">{{config('global.default_currency_code')}}
                <strong> {{ $row->discount_price && $row->discount_price < $row->price_person ? ($row->discount_price) : $row->price_person }}</strong>
            </h3>
            <p class="mb-0 text-white">per person</p>
        </div>
        <div class="splidunew-box-img">
            <img src="{{config('app.CDN_URL').$row->image}}" class="img-fluid" alt="" />
        </div>
        <div class="splidunew-box-content bgdark-splidu mt-1 mb-1">
            <div class="content-left">
                <h4 class="experience-title">
                    {{$row->name ?? ($row->title ?? '')}}
                </h4>
                @php
                    $cusins = [];
                @endphp
                @foreach($row->cuisines as $c_key => $cuisine)
                    @php
                        $cusins[] = $cuisine->title ?? ($cuisine['title'] ?? '');
                    @endphp
                @endforeach
                <p class="splidunew-box-cusines mt-1"> {{(implode(', ', $cusins)) ?? ''}}</p>
            </div>
            <div class="content-right">
                <a href="javascript:Void();" onclick="loadShareModal({{$row->id}},'dining')">
                    <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg" width="20" alt="" />
                </a>
                <span class="filled" onclick="addToFav('dining',{{$row->id}})">
                    <i class="dining-fav-{{$row->id}}  @if($row->is_fav == 1) fa-solid fa-heart text-white @else far fa-heart text-white @endif  animate__animated"></i>
                </span>
            </div>
        </div>
        <a href="{{route('experience',$row->id)}}" class="overlay-newlink"></a>
    </div>
</div>
