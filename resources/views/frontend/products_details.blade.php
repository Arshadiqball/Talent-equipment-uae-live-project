@extends('frontend.homepage_layouts.content')
@php
        $description = $product['product_desc'];
        $des_word_array = explode(' ',$description);
        $des_word_count = count($des_word_array);

        if($des_word_count > 15){
         $des_arr = array_slice($des_word_array, 0, 15);
         $description = implode(" ",$des_arr);
         $description = $description.'...';
        }

    @endphp

@if(true) 
        <!-- //ignored -->
    @section('metaTags')
        <meta property="og:title" content="{{$product['product_name']}}">
        <meta property="og:description" content="{{$description}}">
        <meta property="og:image" content="{{$product['product_images'][0] ?? ''}}">
        <meta property="og:url" content="{{route('home',['product_id'=>$product['product_id']])}}">
        <meta name="twitter:card" content="{{$product['product_images'][0] ?? ''}}">
    @endsection
@endif



@section('content')

    <!-- Start Page Title Area -->
    <div class="page-title-area">
        <div class="container">
            <div class="page-title-content">
                <h1>Products Details</h1>
                <ul>
                    <li><a href="{{route('home')}}">Home</a></li>
                    <li>Products Details</li>
                </ul>
            </div>
        </div>
    </div>
    <input type="hidden" value="{{ route('products_variants_details') }}" id="products_variants_details" name="products_variants_details">
    <form method="POST" class="form-cart" id="add_to_cart_form">
    @csrf
        <input type="hidden" value="{{ $product['product_id'] }}" id="product_id" name="product_id">
        <input type="hidden" value="{{ route('add_to_cart') }}" id="send_url" name="send_url">
        <input type="hidden" value="{{ $product['product_variant_id'] }}" id="product_variant_id" name="product_variant_id">
    </form>

    <!-- End Page Title Area -->
    <!-- Start Products Details Area -->
    <div class="products-details-area ptb-100">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-5 col-md-12">
                    <div class="products-details-thumbs-image">
                        <ul class="products-details-thumbs-image-slides">
                        	@foreach($product['product_images'] as $row)
                            	<li>
                                    <a href="javascript:void(0);" data-fancybox="gallery" data-src="{{$row}}">
                                        <img src="{{$row}}" alt="image" />
                                    </a>
                                </li>
                        	@endforeach
                        </ul>
                        <div class="slick-thumbs">
                            <ul>
                            	@foreach($product['product_images'] as $row)
	                            	<li><img src="{{$row}}" alt="image" /></li>
	                        	@endforeach
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-7 col-md-12">
                    <div class="products-details-desc">
                        <h3>{{$product['product_name']}}</h3>
                        <div class="price product_price">
                            @include('frontend.partials.product_details.product_price')
                        </div>
                        <div class="rating">
                           <!--  <i class="bx bxs-star"></i>
                            <i class="bx bxs-star"></i>
                            <i class="bx bxs-star"></i>
                            <i class="bx bxs-star"></i>
                            <i class="bx bxs-star"></i> -->
                        </div>
                        <p class="product_details_description">
                            <!-- {{$product['product_desc']}} -->
                            
                            {{$description}} 
                            @if($des_word_count > 15)
                                <a href="#description" >Read More</a>
                            @endif
                        </p>
                        @if(count($product['product_variations']))
	                        @foreach($product['product_variations'] as $row)

	                        <div class="atrr-select select-box-checked">
	                            <span>Select {{$row['attribute_name']}}:</span>
	                            <div class="values">
	                            	@foreach($row['attribute_values'] as $v_row)
	                                <label class="select-radio">
	                                    <input type="radio" class="click_variants"  name="product_variant_id"  @if($v_row['is_selected'] == 1) checked="checked" @endif value="{{$v_row['attribute_value_name']}}" data-var_id="{{$v_row['product_attribute_id']}}" />
	                                    <span class="txt">{{$v_row['attribute_value_name']}}</span>
	                                    <span class="checkmark"></span>
	                                </label>
	                                @endforeach
	                                <!-- <label class="select-radio">
	                                    <input type="radio" name="radio" />
	                                    <span class="txt">Medium</span>
	                                    <span class="checkmark"></span>
	                                </label>
	                                <label class="select-radio">
	                                    <input type="radio" name="radio" />
	                                    <span class="txt">Large</span>
	                                    <span class="checkmark"></span>
	                                </label> -->
	                            </div>
	                        </div>
	                        @endforeach

                        @endif
                        <div class="products-add-to-cart qty_selection ">
                            @include('frontend.partials.product_details.qty_selection')
                            <!-- <div class="input-counter">
                                <span class="minus-btn"><i class="bx bx-minus"></i></span>
                                <input type="text" class="qty_selection_input_" value="1" max="{{$product['stock_quantity']}}" min="1" />
                                <span class="plus-btn"><i class="bx bx-plus"></i></span>
                            </div>  
                            <button type="submit" class="default-btn"><span>Add to Cart</span></button> -->
                            
                        </div>
                        <a href="javascript:void(0);" onclick="addToFav({{$product['product_id']}})"  class="add-to-wishlist"><i class="bx {{$product['is_liked'] ? 'bxs-heart' : 'bx-heart'}} added_to_wish"></i> Add to wishlist</a>
                        <ul class="products-info product_info">
                            @include('frontend.partials.product_details.product_info')
                        </ul>
                        <div class="products-share">
                            @include('frontend.partials.product_details.share')
                        </div>
                    </div>
                </div>
                <div class="col-lg-12 col-md-12">
                    <div class="products-details-tabs">
                        <ul class="nav nav-tabs" id="myTab" role="tablist">
                            <li class="nav-item">
                                <button class="nav-link active" id="description-tab" data-bs-toggle="tab" data-bs-target="#description" type="button" role="tab" aria-controls="description" aria-selected="false">Description</button>
                            </li>
                            <!-- <li class="nav-item">
                                <button
                                    class="nav-link"
                                    id="additional-information-tab"
                                    data-bs-toggle="tab"
                                    data-bs-target="#additional-information"
                                    type="button"
                                    role="tab"
                                    aria-controls="additional-information"
                                    aria-selected="false"
                                >
                                    Additional Info
                                </button>
                            </li> -->
                            <!-- <li class="nav-item">
                                <button class="nav-link" id="reviews-tab" data-bs-toggle="tab" data-bs-target="#reviews" type="button" role="tab" aria-controls="reviews" aria-selected="false">Reviews</button>
                            </li> -->
                        </ul>
                        <div class="tab-content" id="myTabContent">
                            <div class="tab-pane fade show active" id="description" role="tabpanel">
                                 {{$product['product_desc']}}
                            </div>
                            <div class="tab-pane fade" id="additional-information" role="tabpanel">
                                <div class="table-responsive">
                                    <table class="table table-striped">
                                        <tbody>
                                            <tr>
                                                <td>Handle Height</td>
                                                <td>40-45″</td>
                                            </tr>
                                            <tr>
                                                <td>Width</td>
                                                <td>24″</td>
                                            </tr>
                                            <tr>
                                                <td>Wheels</td>
                                                <td>12″</td>
                                            </tr>
                                            <tr>
                                                <td>Dimensions</td>
                                                <td>10 × 10 × 10 cm</td>
                                            </tr>
                                            <tr>
                                                <td>Material</td>
                                                <td>Iron</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                            <div class="tab-pane fade" id="reviews" role="tabpanel">
                                
                                {{--@include('frontend.partials.product_details.product_reviews')
                                @include('frontend.partials.product_details.add_review')--}}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            @if(count($product['similar_products']))
            <!-- Start Products Area -->
            <div class="row align-items-center">
                <div class="products-area mt-5">
                    <div class="section-title left-title">
                        <h2>Similar Products</h2>
                        <a href="{{route('products',['category_id'=>$product['category_id']])}}" class="default-btn"><span>View All</span></a>
                    </div>
                    <div class="products-slides owl-carousel owl-theme">
                        @php
                        $products['list'] = $product['similar_products'];
                        @endphp
                        @include('frontend.partials.featured_products')                
                    </div>
                </div>
            </div>
            @endif
        </div>
    </div>
    <!-- End Products Details Area -->

@endsection
@section("script")

<script>


    $(document).ready(function(){
    $(".add_to_cart").on("click", function() {
        var cart = $(".shopping-cart");
        // var imgtodrag = $(this).parent("li.slick-current").find("img").eq(0);
        var imgtodrag = $("li.slick-current").find("img").eq(0);
        console.log(imgtodrag);
        if (imgtodrag) {
            var imgclone = imgtodrag
            .clone()
            .offset({
                top: imgtodrag.offset().top,
                left: imgtodrag.offset().left
            })
            .css({
                opacity: "0.5",
                position: "absolute",
                height: "150px",
                width: "150px",
                "z-index": "9999"
            })
            .appendTo($("body"))
            .animate(
                {
                top: cart.offset().top + 10,
                left: cart.offset().left + 10,
                width: 75,
                height: 75
                },
                1000,
                "easeInOutExpo"
            );

            setTimeout(function() {
            cart.effect(
                "shake",
                {
                times: 2
                },
                200
            );
            }, 1500);

            imgclone.animate(
            {
                width: 0,
                height: 0
            },
            function() {
                $(this).detach();
            }
            );
        }
        });
    });
    Fancybox.bind('[data-fancybox="gallery"]', {
        compact: false,
        contentClick: "iterateZoom",
        Images: {
          Panzoom: {
            maxScale: 1,
          },
        },
        Toolbar: {
          display: {
            left: [
              "infobar",
            ],
            middle : [],
            right: [
              "iterateZoom",
              "close",
            ],
          }
        }
    }); 
</script>

@endsection