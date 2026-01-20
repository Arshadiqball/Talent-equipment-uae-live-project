@extends('web.layouts.content') 
@section('content')
 <!-- Sidebar Page Container -->
		<section class="sidebar-page-container pt-0">
			<div class="auto-container">
				<div class="row">
					<div class="col-sm-12">
						<div class="inner-box thank-page">
							<!-- Service Two -->
							<section class="service-two products-grid-sec cart-product-list" style="background: #fff; padding: 0;">
								<lottie-player src="https://lottie.host/e1472144-1703-426a-9da8-859935480ab7/dhq2aHRiF2.json" background="Transparent" speed="1" style="width: 450px; height: 450px; margin: 0 auto;" direction="1" mode="normal" autoplay></lottie-player>
								<div class="text-center content">
									<h2>Thank you</h2>
									<p>Your request submitted successfully! Our representative contact to you soon</p>
									<a href="{{url('/')}}" class="link-btn theme-btn btn-style-one">Back to Home</a>
								</div>
							</section>
							<!--End Service Two -->
						</div>
					</div>
				</div>
			</div>
		</section>
		<!-- End Sidebar Page Container -->
	@endSection