@extends('web.layouts.content') 
@section('content')



        <!-- History Style Two -->
		<section class="history-style-two">
			<div class="auto-container">
				<div class="content">
					<div class="title-box">
						<div class="icon">
							<span class="flaticon-seo"></span>
						</div>
						<h3>Feel Free To Know <span>More Us</span></h3>
						<h2>Talent Equipment Oil & Natural Gas Oil & GAS Division</h2>
					</div>
					<p>{!! $aboutcontent->desc_en !!}</p>
					
				</div>
			</div>
		</section>
		<!-- End History Style Two -->
    
    <!-- Service -->
    <section class="service style-two pt-0">
    	<div class="anim-icons">
			<span class="icon shape-1 wow fadeInLeft" data-wow-delay="200ms" data-wow-duration="1200ms"><img src="{{asset('web_assets')}}/assets/images/shape/service-shape-1.png" alt=""></span>
			<span class="icon shape-2 wow fadeInRight" data-wow-delay="200ms" data-wow-duration="1200ms"><img src="{{asset('web_assets')}}/assets/images/shape/service-shape-2.png" alt=""></span>
		</div>
    	<div class="auto-container">
    		<!-- <div class="sec-title center wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
				<h3>Know More About of <span>Busifix Consulting</span></h3>
				<h2>We Have Tried To <span>Our Best</span></h2>
			</div> -->
    		<div class="row">
					<div class="col-xl-12 col-sm-12" data-wow-delay="600ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/employee_training_is_important.png" alt=""></div>
							<div class="lower-content">
								<h3>Company</h3>
								<h2><a href="#">{{$vissioncontent->title_en}}</a></h2>
								<p>{!! $vissioncontent->desc_en !!}</p>
								
							</div>
						</div>
					</div>
    		</div>
    		<div class="text wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms"><p>Reality is main point in our life So if any need more. Please drop a message. <a href="{{route('contact_us')}}">Contact us</a></p></div>
    	</div>
    </section>
    <!--End Service -->
    
    
		<!--About us -->
		<section class="about-us" style="display: none;">
			<div class="auto-container">
				<div class="row">
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="image-box"><img src="{{asset('web_assets')}}/assets/images/about/aboutus-1-1.png" alt=""></div>
					</div>
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="content">
							<div class="sec-title" data-wow-delay="200ms" data-wow-duration="1200ms">
								<h3>About the <span>Talent Equipment Oil & Natural Gas</span></h3>
								<h2>Talent Equipment Oil & Natural Gas<br> <span>Oil & GAS Division </span></h2>
								<p>We are a leading supplier of the complete range of laboratory products, with a wide
									Sub dealers’
									network We strive to advance people's knowledge and their ability to enhance their
									quality of life.
									We also provide long term 'instrument maintenance' contracts along with varied after
									sales services.
									Today, we are fully equipped to cater the complete requirement of Laboratory
									equipment/Instrument to
									all the industries.</p>
							</div>
						
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End About us -->
    
    
    <!-- Clients Two -->
    <section class="clients two style-two" style="display: none;">
    	<div class="auto-container wow fadeInUp" data-wow-delay="200ms">
    		<!--Sponsors Carousel-->
            <div class="theme_carousel owl-theme owl-carousel" data-options='{"loop": true, "margin": 0, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 300, "responsive":{ "0" :{ "items": "1" }, "600" :{ "items" : "2" }, "768" :{ "items" : "3" } , "992":{ "items" : "4" }, "1200":{ "items" : "5" }}}'>
                <div class="slide-item"><figure class="image-box"><a href="#"><img src="{{asset('web_assets')}}/assets/images/clients/clients-1.png" alt=""></a></figure></div>
                <div class="slide-item"><figure class="image-box"><a href="#"><img src="{{asset('web_assets')}}/assets/images/clients/clients-2.png" alt=""></a></figure></div>
                <div class="slide-item"><figure class="image-box"><a href="#"><img src="{{asset('web_assets')}}/assets/images/clients/clients-3.png" alt=""></a></figure></div>
                <div class="slide-item"><figure class="image-box"><a href="#"><img src="{{asset('web_assets')}}/assets/images/clients/clients-4.png" alt=""></a></figure></div>
                <div class="slide-item"><figure class="image-box"><a href="#"><img src="{{asset('web_assets')}}/assets/images/clients/clients-5.png" alt=""></a></figure></div>
            </div>
    	</div>
    </section>

@endsection