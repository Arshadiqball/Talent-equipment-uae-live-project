@extends('web.layouts.content') 
@section('content')
<!-- Sidebar Page Container -->
		<section class="sidebar-page-container">
			<div class="auto-container">
				<div class="row">
					<div class="col-xl-8 col-sm-12">
						<div class="inner-box">
							<!-- Service Two --> 
							<form method="POST" class="form-checkout" id="checkout_form">
						    	@csrf
					    		<input type="hidden" value="{{ route('user.submit_checkout') }}" id="send_url" name="send_url">
					    		<input type="hidden" name="address_id" value="0" form="checkout_form" id="address_id">
								                    
						    </form>
							<section class="service-two products-grid-sec cart-product-list" style="background: #fff; padding: 0;">
								<div class="auto-container">
									<div class="sec-title mb-1"><h3>Delivery Address</h3></div>
									<div class="row wow fadeInUp mb-3" data-wow-delay="600ms" data-wow-duration="1200ms">
										<div class="col-lg-8 col-sm-12">
											<div class="item" id="selected_address"> 
												@if(isset($defaultAddress) &&  $defaultAddress->count() > 0)
												<div class="lower-content">
													<h3><a href="#" style="pointer-events: none;">{{$defaultAddress->first_name.$defaultAddress->last_name}}</a></h3>
													<div class="d-flex justify-content-between">
														<p class="price">{{$defaultAddress->location}}</p>
													</div>
												</div>
												@else
													<div class="lower-content">
														<h3><a href="#" style="pointer-events: none;">No Address Found</a></h3>
														
													</div>
												@endif
												

								                     
								                   
											</div>
										</div>
										<div class="col-lg-4 col-sm-12">
											<div class="item">
												<div class="lower-content">
													  <div class="qty-wrap">
															<button class="choose-btn" data-toggle="modal" data-target="#addressModal">Choose Another Address</button>
														</div>
													</div>
												</div>
											</div>
									</div>

									
									<div class="sec-title mb-1"><h3>Payment Method</h3></div>
									<div class="row wow fadeInUp" data-wow-delay="600ms" data-wow-duration="1200ms">
										<div class="col-lg-12 col-sm-12">
											<div class="item">
												<div class="lower-content">
													
										  <div class="form-check">
											
											 <input type="radio" class="form-check-input"  name="payment_type" id="defaultCheck1" form="checkout_form" value="2">
											<label class="form-check-label" for="defaultCheck1">
												<h3><a href="#" style="pointer-events: none;"><i class="fab fa-cc-visa mr-2"></i> Debit / Credit Payment</a></h3>
											</label>
										  </div>
												</div>
											</div>
										</div>
										<!-- <div class="col-lg-12 col-sm-12">
											<div class="item">
												<div class="lower-content">
													
										  <div class="form-check">
											<input class="form-check-input" name="payment_type" type="radio" value="3" id="defaultCheck2" form="checkout_form">
											<label class="form-check-label" for="defaultCheck2">
												<h3><a href="#" style="pointer-events: none;"><i class="fab fa-cc-paypal mr-2"></i> Online Wallets</a></h3>
											</label>
										  </div>
												</div>
											</div>
										</div> -->
										<div class="col-lg-12 col-sm-12">
											<div class="item">
												<div class="lower-content">
													
										  <div class="form-check">
											<input class="form-check-input" name="payment_type" type="radio" value="1" id="defaultCheck3" form="checkout_form">
											<label class="form-check-label" for="defaultCheck3">
												<h3><a href="#" style="pointer-events: none;"><i class="fas fa-money-bill mr-2"></i> Cash on Delivery</a></h3>
											</label>
										  </div>
												</div>
											</div>
										</div>
									</div>

									<div class="sec-title mb-1"><h3>Item List</h3></div>
									<div class="row wow fadeInUp" data-wow-delay="600ms" data-wow-duration="1200ms">
										@include('web.partials.cartitem')
										
										
									</div>
								</div>
							</section>
							<!--End Service Two -->
						</div>
					</div>
					
					
					<div class="col-xl-4 col-sm-12">
						<aside class="sidebar" id="cart_summary">
						   
						   <!-- Post Widget -->
						   <div class="sidebar-widget post">
							   <div class="sidebar-title"><h3>Price Details</h3></div>
							   <div class="widget-content">
								   <ul>
									   <li class="d-flex justify-content-between">Sub total <span>{{displayAmount($cart['cart_total'])}}</span></li>
									   <li class="d-flex justify-content-between">Tax <span>{{displayAmount($cart['tax_amount'])}}</span></li>
									   <li class="d-flex justify-content-between">Delivery Charge <span>{{displayAmount($cart['delivery_charge'])}}</span></li>
									   <!-- <li class="d-flex justify-content-between">Offer <span>AED 300.00</span></li> -->
									   <li class="d-flex justify-content-between">Grand total <span class="bold">{{displayAmount($cart['grand_total'])}}</span></li>
								   </ul>
							   </div>
							   <button type="submit" form="checkout_form" class="theme-btn btn-style-one checkout-btn mt-3"><span>Pay now</span></button>
							  <!--  <a href="" class="theme-btn btn-style-one checkout-btn mt-3"><span class="btn-title">Pay now</span></a> -->
						   </div>
						   
					   </aside>
				   </div>
				</div>
			</div>
		</section>
		<input type="hidden" value="{{ route('update_cart') }}" id="update_cart_url" name="update_cart_url">
    				<input type="hidden" value="{{ route('remove_cart') }}" id="remove_cart_url" name="remove_cart_url">
	
@endSection

@section('script')
	@include('web.partials.address')
@endSection