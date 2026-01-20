@extends('frontend.homepage_layouts.content')

@section('content')


        <!-- Start Page Title Area -->
        <div class="page-title-area">
            <div class="container">
                <div class="page-title-content">
                    <h1>Cart</h1>
                    <ul>
                        <li><a href="{{route('home')}}">Home</a></li>
                        <li>Cart</li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- End Page Title Area -->

    <input type="hidden" value="{{ route('update_cart') }}" id="update_cart_url" name="update_cart_url">
    <input type="hidden" value="{{ route('remove_cart') }}" id="remove_cart_url" name="remove_cart_url">

        <!-- Start Cart Area -->
		<div class="cart-area ptb-100">
            <div class="container">
                <form class="cart_avaiable @if(count($cart['cart_items']))  @else d-none @endif">
                    <div class="cart-table table-responsive">
                        <table class="table table-bordered">
                            <thead>
                                <tr class="table-dark">
                                    <th scope="col"></th>
                                    <th scope="col">Product</th>
                                    <th scope="col">Price</th>
                                    <th scope="col">Quantity</th>
                                    <th scope="col">Total</th>
                                </tr>
                            </thead>
                            <tbody id="cart_items">
                                @include('frontend.partials.cart.cart_items')
                            </tbody>
                        </table>
                    </div>
                    <div class="cart-buttons d-none">
                        <div class="row align-items-center">
                            <div class="col-lg-7 col-sm-12 col-md-7">
                                <div class="shopping-coupon-code">
                                    <input type="text" class="form-control" placeholder="Coupon code" name="coupon-code" id="coupon-code">
                                    <button type="submit">Apply Coupon</button>
                                </div>
                            </div>
                            <div class="col-lg-5 col-sm-12 col-md-5 text-end">
                                <!-- <a href="{{url('cart')}}" class="default-btn"><span>Update Cart</span></a> -->
                            </div>
                        </div>
                    </div>
                    <div class="cart-totals">
                    	<span id="cart_summary">
                         	@include('frontend.partials.cart.cart_summary')
                    	</span>
                        <a href="{{url('checkout')}}" class="default-btn"><span>Proceed to Checkout</span></a>
                    </div>
                </form>
                <div class="text-center mt-4 empty_cart @if(count($cart['cart_items'])) d-none @else @endif">
                    <img src="{{asset('homepage')}}/assets/images/empty_cart.png" class="img-fluid mb-4" width="200" alt="">
                    <h6>
                        <a href="{{route('products')}}" class="default-btn"><span>Go to Products List</span></a>
                    </h6>
                </div>
            </div>
        </div>
		<!-- End Cart Area -->
    

@endsection
@section("script")

<script type="text/javascript">
        
</script>

@endsection