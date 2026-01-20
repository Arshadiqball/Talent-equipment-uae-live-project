@forelse($products['list'] as $g_key => $product)
    <div class="col-lg-3 col-md-6 col-sm-6">
        <div class="single-products-box">
            <div class="image">
                <a href="{{route('products_details',$product->id)}}" class="d-block">
                    @php
                    $image = $product->inventory->image;
                    @endphp
                    @if(count($image))
                    <img src="{{$image[0] ?? ''}}" alt="{{$product->product_name}}" />
                    @endif
                </a>
                <ul class="products-button">
                    <li>
                        <a href="{{url('cart')}}"><i class="bx bx-cart-alt"></i></a>
                    </li>
                    <li>
                        <a href="{{url('wishlist')}}"><i class="bx bx-heart"></i></a>
                    </li>
                    <li>
                        <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                    </li>
                    <li>
                        <a href="{{route('products_details',$product->id)}}"><i class="bx bx-link-alt"></i></a>
                    </li>
                </ul>
            </div>
            <div class="content">
                <h3><a href="{{route('products_details',$product->id)}}">{{$product->product_name}}</a></h3>
                <div class="price">
                    @if($product->inventory->regular_price > $product->inventory->sale_price)
                    <span class="new-price">{{config('global.default_currency_code')}} {{$product->inventory->sale_price}}</span>
                    <span class="old-price">{{config('global.default_currency_code')}} {{$product->inventory->regular_price}}</span>
                    @else
                    <span class="new-price">{{config('global.default_currency_code')}} {{$product->inventory->sale_price}}</span>
                    @endif
                </div>
                <div class="rating">
                    <!-- <i class="bx bxs-star"></i>
                    <i class="bx bxs-star"></i>
                    <i class="bx bxs-star"></i>
                    <i class="bx bxs-star"></i>
                    <i class="bx bxs-star"></i> -->
                </div>
            </div>
        </div>
    </div>
@empty
    <div class="text-center mt-4">
        <img src="{{asset('homepage')}}/assets/images/product-not-found.jpg" class="img-fluid mb-4" width="300" alt="">
        <!-- <h6>No Product Found</h6> -->
    </div>
@endforelse
{{--!! $products['list']->appends($_GET)->links('frontend.partials.pagination') !!--}}