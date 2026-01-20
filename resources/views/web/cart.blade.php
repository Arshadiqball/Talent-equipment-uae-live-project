@extends('web.layouts.content') 
@section('content')
<?php //print_r($cart['cart_items']); die(); ?>
 <!-- Sidebar Page Container -->
		<section class="sidebar-page-container">
			<div class="auto-container">
				<div class="row">
					<div class="col-xl-8 col-sm-12">
						<div class="inner-box">
							<!-- Service Two -->
							<section class="service-two products-grid-sec cart-product-list" style="background: #fff; padding: 0;">
								<div class="auto-container">
									<div class="row wow fadeInUp" id="cart_items" data-wow-delay="600ms" data-wow-duration="1200ms">
										@include('web.partials.cartitem') 
										
									</div>
								</div>
							</section>
							<!--End Service Two -->
						</div>
					</div>
					<input type="hidden" value="{{ route('update_cart') }}" id="update_cart_url" name="update_cart_url">
    				<input type="hidden" value="{{ route('remove_cart') }}" id="remove_cart_url" name="remove_cart_url">

					@if($cart['cart_items']->count())
					<div class="col-xl-4 col-sm-12">
						<aside class="sidebar" id="cart_summary">
						   
						   <!-- Post Widget -->
						  @include('web.partials.cart_summary')
						   
					   </aside>
				   </div>
				   	@endif
				   	<div class="col-12  empty_cart @if($cart['cart_items']->count() > 0 ) d-none @endif">
	    <div class="text-center">
	        <video width="440px" class="mx-auto" loop="true" autoplay="autoplay" muted>
              <source src="{{asset('web_assets')}}/assets/video/empty-cart.mp4" type="video/mp4" />
            </video>
            <h3 class="mt-0">Cart is Empty</h3>
	    </div>
	</div>

				</div>
			</div>
		</section>
		<!-- End Sidebar Page Container -->
@endSection