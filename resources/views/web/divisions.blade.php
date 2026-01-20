@extends('web.layouts.content') 
@section('content')
    <!-- Service -->
    <section class="service style-two">
    	<div class="anim-icons">
			<span class="icon shape-1 wow fadeInLeft" data-wow-delay="200ms" data-wow-duration="1200ms"><img src="assets/images/shape/service-shape-1.png" alt=""></span>
			<span class="icon shape-2 wow fadeInRight" data-wow-delay="200ms" data-wow-duration="1200ms"><img src="assets/images/shape/service-shape-2.png" alt=""></span>
		</div>
    	<div class="auto-container">
    		<div class="sec-title center wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
				<h3>Know More About of <span>Business Divisions</span></h3>
				<h2>We Have Tried To <span>Our Best</span></h2>
			</div>
    		<div class="row">
    			@foreach($industries as $ech)
    			<div class="col-lg-6 col-sm-12 wow " data-wow-delay="200ms" data-wow-duration="1200ms">
    				<div class="item">
    					<div class="image"><img src="{{$ech->banner_image}}" alt=""></div>
    					<div class="lower-content">
    						<h3>Explore Our</h3>
							<h2><a href="#">{{$ech->name}}</a></h2>
							<p>{{$ech->description}}</p>
							<div class="btn-box"><a href="{{route('products').'?industry='.$ech->id}}" class="theme-btn btn-style-one"><span class="btn-title">Explore Now</span></a></div>
    					</div>
    				</div>
    			</div>
    			@endforeach
    			
    		</div>
    		<div class="text wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms"><p>Reality is main point in our life So if any need more. Please drop a message. <a href="{{route('contact_us')}}">Contact us</a></p></div>
    	</div>
    </section>
    <!--End Service -->
    @endSection
