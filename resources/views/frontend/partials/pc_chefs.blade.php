@if(isset($data['pc_chefs']) && count($data['pc_chefs']) > 0 )
    @forelse($data['pc_chefs'] as $key => $row)
        <div class="col-xl-4 col-lg-6 col-md-6 mb-4 position-relative">

            <div class="splidunew-box h-100 position-relative bg-white">
                    @if($row->leaf_status)
                        <div class="has-leaf">
                            <img src="{{asset('homepage/web_assets')}}/image/leaf.svg" alt="">
                        </div>
                    @endif
                    <div class="splidunew-box-img">
                        <img src="{{config('app.CDN_URL').$row->chef_masterimage  }}" class="img-fluid" alt="" />
                    </div>
                    <div class="splidunew-box-content bg-white mt-1 mb-1">
                        <div class="content-left">
                            <h4 class="experience-title">
                                {{$row->brand_name}}
                            </h4>

                            @php
                                $cusins = [];
                            @endphp
                            @foreach($row->cuisines as $c_key => $cuisine)
                                @php
                                    $cusins[] = $cuisine->title ?? ($cuisine['title'] ?? '');
                                @endphp
                            @endforeach
                            <p class="splidunew-box-cusines text-muted mt-1"> {{(implode(', ', $cusins)) ?? ''}}</p>
                        </div>
                        <div class="content-right">
                            <a href="javascript:Void();" onclick="loadShareModal({{$row->id}},'chef')">
                                <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg" width="20" alt="" />
                            </a>

                            <span class="filled" onclick="@if(isset($remove_route)) removeFromFav('private_chef',{{$row->id}}) @else addToFav('private_chef',{{$row->id}}) @endif">
                                <!-- addToFav('chef',{{$row->id}}) -->
                                <i class="chef-fav-{{$row->id}}  @if($row->favorite_count == 1) fa-solid fa-heart text-black @else far fa-heart text-black @endif  animate__animated"
                                ></i>
                             </span>
                        </div>
                    </div>
                    <a href="{{route('private_chef_details',$row->id)}}" class="overlay-newlink"></a>
                </div>
        </div>


    @empty
        <div class="text-white text-center">
            <img src="{{asset('homepage/web_assets')}}/image/logo/pc_icon.png" class="img-fluid mb-4" width="120" alt="">
            <h6>Sorry! Nothing matches your search...</h6>
        </div>
    @endforelse
    @if($data['show_paginate'] )
    <div class="col-12 mt-4">
        <nav aria-label="Page navigation example">
            {!! $data['pc_chefs']->appends($_GET)->links('frontend.partials.pagination') !!}
        </nav>
    </div>
    @endif
@else
    <div class="text-white text-center">
        <img src="{{asset('homepage/web_assets')}}/image/logo/pc_icon.png" class="img-fluid mb-4" width="120" alt="">
        <h6>Sorry! Nothing matches your search...</h6>
    </div>
@endif
{{--

    
<div class="col-lg-4 col-md-6 col-12 mb-4">
    <div class="chef-card">
        <div class="image-text-overlay text-bottom-left" style="background-image: url({{config('app.CDN_URL').$row->chef_masterimage  }});">
            <div class="overlay-content">
                <a href="{{route('private_chef_detail',$row->id)}}" class="overlay-link"> </a>
            </div>
            <div class="overlay-white"></div>
        </div>
        <div class="overlay-content-inner">
            <div class="overlay-content-left">
                <div>
                    <a href="{{route('private_chef_detail',$row->id)}}" class="chef-title">{{$row->brand_name}}</a> 
                    @if($row->pc_review_count >= 5)
                        <span class="star-rate"><i class="fa-solid fa-star me-2"></i> {{number_format($row->pc_avg_review,1)}}</span>
                    @endif

                </div>

                @php
                        $cusins = [];
                    @endphp
                    @foreach($row->cuisines as $c_key => $cuisine)
                        @php
                            $cusins[] = $cuisine->title ?? ($cuisine['title'] ?? '');
                        @endphp
                    @endforeach
                <a href="{{route('private_chef_detail',$row->id)}}" class="chef-subtext">{{(implode(', ', $cusins)) ?? ''}}</a>
            </div>
            <div class="overlay-content-right">
                 <a href="javascript:Void();" onclick="loadShareModal({{$row->id}})">
                        <span class="filled">
                            <i class="bx bx-share-alt"></i>
                        </span>
                    </a>
                    <span class="filled" onclick="#">
                        <!-- addToFav('chef',{{$row->id}}) -->
                        <i class="chef-fav-{{$row->id}}  @if($row->is_fav == 1) fa-solid fa-heart text-white @else far fa-heart text-white @endif  animate__animated"
                        ></i>
                     </span>
            </div>
        </div>
    </div>
</div>

--}}