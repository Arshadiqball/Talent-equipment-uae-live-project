<h2>Wishlist</h2>
<div class="wishlist-area">
    <div class="">
        @if(count($my_wishlist))
        <form>
            <div class="wishlist-table table-responsive d-none">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th scope="col">Product</th>
                            <th scope="col">Name</th>
                            <th scope="col">Unit Price</th>
                            <th scope="col">Stock Status</th>
                            <th scope="col">Shop Now</th>
                            <th scope="col"></th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($my_wishlist as $product)
                        <tr>
                            <td>
                                <a href="{{route('products_details',$product->id)}}">
                                    @php
                                    $image = $product->inventory->image;
                                    @endphp
                                    @if(count($image))
                                    <img src="{{$image[0] ?? ''}}" alt="{{$product->product_name}}" />
                                    @endif
                                </a>
                            </td>
                            <td><a href="{{route('products_details',$product->id)}}">{{config('global.default_currency_code')}} {{$product->product_name}}</a></td>
                            <td class="product-price">{{config('global.default_currency_code')}} {{$product->inventory->sale_price}}</td>
                            <td class="product-stock-status">
                                
                                @if($product->inventory->stock_quantity)
                                <span class="in-stock"><i class='bx bx-check-circle'></i> In Stock</span>
                                @endif
                            </td>
                            <td>
                                <a href="{{route('products_details',$product->id)}}" class="default-btn"><span>Shop Now</span></a>
                            </td>
                            <td><a href="javascript:void(0);" onclick="addToFav({{$product->id}})" class="remove">
                                <i class='bx bx-trash-alt'></i>
                                <!-- <i class="bx bxs-heart "></i>  -->
                            </a></td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="row">
            @foreach($my_wishlist as $product)
                <div class="col-lg-4 col-md-6 col-sm-6 col-12 mb-4">
                    <div class="whishlist_box mb-0 h-100">
                        <div class="image position-relative">
                            <a href="{{route('products_details',$product->id)}}">
                                @php
                                $image = $product->inventory->image;
                                @endphp
                                @if(count($image))
                                <img src="{{$image[0] ?? ''}}" alt="{{$product->product_name}}" />
                                @endif
                            </a>
                        </div>
                        <div class="content mt-2">
                            <h3><a href="{{route('products_details',$product->id)}}">{{$product->product_name}}</a></h3>
                            <h6>{{config('global.default_currency_code')}} {{$product->inventory->sale_price}}</h6>
                            <div class="d-flex align-items-center gap-2 justify-content-between mb-2">
                                @if($product->inventory->stock_quantity)
                                    <span class="in-stock" style="color: var(--primaryColor);"><i class='bx bx-check-circle'></i> In Stock</span>
                                    @else
                                    <span class="out-stock text-danger"><i class='bx bx-x-circle' ></i> Out of Stock</span>
                                @endif
                                <a href="javascript:void(0);" onclick="addToFav({{$product->id}})" class="remove green_color">
                                    <i class='bx bxs-heart'></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                @endforeach
            </div>
        </form>
        
        @else
        <div class="text-center mt-4">
            <img src="{{asset('homepage')}}/assets/images/product-not-found.jpg" class="img-fluid mb-4" width="300" alt="">
            <h6>
                <a href="{{route('products')}}" class="default-btn"><span>Go to Products List</span></a>
            </h6>
        </div>
        @endif
    </div>
</div>
