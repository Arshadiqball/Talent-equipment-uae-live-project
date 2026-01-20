@if(isset($data['chefs']) && count($data['chefs']) > 0 )
{{--&& session('is_'.auth()->user()->id.'_allowed')--}}
    @forelse($data['chefs'] as $ckey => $chef)
        <div class="col-xl-4 col-md-6 mb-4">
            <div class="splidunew-box h-100 position-relative bgdark-splidu">
                @if($chef->leaf_status)
                    <div class="has-leaf">
                        <img src="{{asset('homepage/web_assets')}}/image/leaf.svg" alt="">
                    </div>
                @endif
                <div class="splidunew-box-img">
                    <img src="{{$data['base_url'].$chef->chef_masterimage}}" class="img-fluid" alt="">
                </div>
                <div class="splidunew-box-content bgdark-splidu">
                    <div class="content-left">
                        <h4 class="experience-title">
                            {{$chef->brand_name}}
                            @if($chef->review_count >= 5)
                                <div class="rating-box">
                                    <i class="fa-solid fa-star"></i> {{number_format($chef->review,1)}}
                                </div>
                            @endif
                        </h4>

                        @php
                            $cusins = [];
                        @endphp
                        @foreach($chef->cuisines as $c_key => $cuisine)
                            @php
                                $cusins[] = $cuisine->title ?? ($cuisine['title'] ?? '');
                            @endphp
                        @endforeach
                        <p class="splidunew-box-cusines mt-1"> {{(implode(', ', $cusins)) ?? ''}}</p>
                        
                        
                    </div>
                    <div class="content-right">
                        <a href="javascript:Void();" onclick="loadShareModal({{$chef->id}})">
                            <img src="{{asset('homepage/web_assets')}}/image/icon/share.svg" width="25" alt=""/>
                        </a>
                        <span class="filled" onclick="addToFav('chef',{{$chef->id}})">
                            <i class="chef-fav-{{$chef->id}}  @if($chef->favorite_count == 1) fa-solid fa-heart text-white @else far fa-heart text-white @endif  animate__animated"
                            ></i>
                        </span>

                    </div>
                </div>
                <a href="{{route('underground_dining_chef',$chef->id)}}" class="overlay-newlink"></a>
            </div>
        </div>

       
    @empty
        <div class="text-white text-center">
            <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
            <h6>No Chef Found</h6>
        </div>
    @endforelse
@else
    <div class="text-white text-center">
            <img src="{{asset('homepage/web_assets')}}/image/logo/icon.png" class="img-fluid mb-4" width="120" alt="">
            <h6>No Chef Found</h6>
    </div>
@endif
<div class="col-12 mt-4">
    <nav aria-label="Page navigation example">
        {!! $chefs->appends($_GET)->links('frontend.partials.pagination') !!}
    </nav>
</div>