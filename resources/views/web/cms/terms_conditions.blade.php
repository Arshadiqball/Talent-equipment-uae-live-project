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
    
   
    <!--End Service -->
    
    
		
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