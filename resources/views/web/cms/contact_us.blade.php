@extends('web.layouts.content') 
@section('content')


    
    
    <!-- Contact Info -->
    <section class="contact-info style-two">
    	<div class="auto-container">
    		<div class="full-content wow fadeInUp" data-wow-delay="700ms" data-wow-duration="1200ms" style="background-image: url(assets/images/shape/contact-info.png);">
    			<div class="row">
    				<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="contact">
							<div class="sec-title">
								<h3><span>Our Address</span></h3>
								<h2>Contact <span>Information</span></h2>
							</div>
							@include('web.partials.contact_info')
						</div>
					</div>
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<!-- Contact Form-->
						<div class="contact-form">
							<div class="sec-title">
								<h3><span>Get in Touch</span></h3>
								<h2>Type <span>Message</span></h2>
							</div>
							 @include('web.partials.contact_form')
						</div>
					</div>
    			</div>
    		</div>
    	</div>
    </section>
    <!--End Contact Info -->
    
    
    <!-- Map Two -->
    <section class="map-two">
    	<div class="auto-container">
    		<div class="map">
				<div class="map-column">
					<!-- <div class="map-canvas"
						data-zoom="12"
						data-lat="-37.817085"
						data-lng="144.955631"
						data-type="roadmap"
						data-hue="#ffc400"
						data-title="Envato"
						data-icon-path="assets/images/icons/map-marker.png"
						data-content="Melbourne VIC 3000, Australia<br><a href='mailto:info@youremail.com'>info@youremail.com</a>">
					</div> -->
					<iframe class="map-height" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3634.862413777317!2d54.516456036117006!3d24.35128490941628!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5e40b4b650fcb7%3A0x9c4f4fd6d4d0ac29!2sMusaffah%20-%20M-26%20-%20Abu%20Dhabi%20-%20United%20Arab%20Emirates!5e0!3m2!1sen!2sin!4v1685777547086!5m2!1sen!2sin" width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
				</div>
			</div>
    	</div>
    </section>

@endsection