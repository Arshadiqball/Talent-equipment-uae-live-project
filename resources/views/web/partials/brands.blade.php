<div class="auto-container wow fadeInUp" data-wow-delay="200ms">
	<!--Sponsors Carousel-->
	<div class="theme_carousel owl-theme owl-carousel"
		data-options='{"loop": true, "margin": 0, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 300, "responsive":{ "0" :{ "items": "1" }, "600" :{ "items" : "2" }, "768" :{ "items" : "3" } , "992":{ "items" : "4" }, "1200":{ "items" : "5" }}}'>
		@foreach($brands as $eachbrand)
		<div class="slide-item">
			<figure class="image-box"><a href="#"><img src="{{$eachbrand->image}}" alt=""></a>
			</figure>
		</div>
		@endforeach
		
	</div>
</div>